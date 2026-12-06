#!/usr/bin/env bash
# board.sh: the PULX message board. One folder per checklist item under items/<ID>/.
#   items/<ID>/report.md   the latest rule-12 report. Only that item's session writes it.
#   items/<ID>/next.md     the latest instruction. Only the dispatcher, the overseer or Alistair writes it.
#   items/<ID>/handled     hash of the last report a manager dealt with. Managers only.
# Git history keeps every earlier version. No two writers share a file, so pushes never clash.
#
# Session commands (COSMA):
#   board.sh post ID STATE FILE|-     post your rule-12 report. STATE: running done blocked needs-you idle
#   board.sh wait ID [MINUTES]        wait for a new instruction (default 100 min). Prints it and exits 0.
#                                     Since D78 sessions don't keep one running: board_watch.sh types into
#                                     an idle session's window when an instruction arrives.
#   board.sh jobwait JOBID... [MINUTES]  wait in the background until ALL the given Slurm jobs have left
#                                     the queue (default 600 min), then print their states: one wake-up for
#                                     a whole step (D150). A last argument of at most 5 digits is MINUTES.
#   board.sh show ID                  print your latest instruction (use after a restart)
#   board.sh doc ID FILE...           put docs-only text files (.mmd .json .md .txt) in your item's board
#                                     docs folder (D102: 42 -> docs/flow42/). Never data or search outputs.
# Manager commands (dispatcher, overseer):
#   board.sh pending                  items whose latest report hasn't been dealt with
#   board.sh send ID AUTHORITY FILE|- write the next instruction for ID. Needs BOARD_ROLE.
#   board.sh hold ID [NOTE]           mark ID's report dealt with, without sending anything
#   board.sh beat ROLE                record a heartbeat for ROLE (overseer or dispatcher)
#   board.sh ages                     heartbeat ages, and each item's last report and instruction
#   board.sh log ID                   message history for ID
#   board.sh sync                     pull the latest board
#   board.sh gate [--morning]         QUIET if a dispatcher pass has nothing to do, else WORK and why:
#                                     a pending report, an instruction unanswered for 3 h that STATUS.md
#                                     doesn't list yet, or (--morning) any board change since the
#                                     overseer's last heartbeat. Cheap: run it before reading anything.
#
# Environment: BOARD_DIR (default: this script's folder), BOARD_ROLE (dispatcher|overseer|alistair),
# BOARD_POLL (seconds between checks in wait, default 180), BOARD_COMMIT_TRAILER (text added to commits).
set -u
B=${BOARD_DIR:-$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)}
POLL=${BOARD_POLL:-180}
MAXBODY=12000
REPORT_LINES=40                   # post warns above this many lines (D150: aim for about 25)
RULES="Standing board rules (D150, 6 Dec, Alistair): report once per step: at its end, on a failure, or when
Alistair is needed, not at each job's end. Wait once for all of a step's jobs:
bash ~/pulx-board/board.sh jobwait JOBID1 JOBID2 ... (one wake-up when all have ended). Keep a report to about
25 lines: the outcome, the numbers that matter, what is needed and from whom, and where the detail is (a
summary.txt section on COSMA). Put long tables in that section, not on the board."
STATES="running done blocked needs-you idle"
DOCS_ALLOWED="42:flow42"          # item:folder pairs allowed under docs/ (D102); CLAUDE.md lists them

die() { echo "board.sh: $*" >&2; exit 1; }
g() { git -C "$B" "$@"; }
now() { date -u +%Y-%m-%dT%H:%MZ; }
[[ -d $B/.git ]] || die "$B is not the board clone (set BOARD_DIR)"
mkdir -p "$B/.local" || die "cannot write in $B"
LOCKFILE=$B/.git/board.lock

locked() {  # run a command while holding the board lock, so sessions sharing one clone take turns
    ( flock -w 300 9 || { echo "board.sh: lock busy for 5 min" >&2; exit 1; }; "$@" ) 9>"$LOCKFILE"
}
checkid() { [[ ${1:-} =~ ^[a-z0-9][a-z0-9-]{0,19}$ ]] || die "bad item ID '${1:-}' (use the checklist number, or merge)"; }
seq_of() {  # seq_of <git rev> <path>  -> the seq: header of that file at that revision, else 0
    local s
    s=$(g show "$1:$2" 2>/dev/null | sed -n '1,8s/^seq: *\([0-9][0-9]*\).*/\1/p' | head -n 1)
    echo "${s:-0}"
}
field_of() {  # field_of <file> <name>   (prints - if the file or field is missing)
    local v=""
    [[ -f $1 ]] && v=$(sed -n "1,8s/^$2: *//p" "$1" | head -n 1)
    echo "${v:--}"
}
readbody() {  # readbody FILE|-  -> body on stdout
    local src=$1 body
    if [[ $src == - ]]; then body=$(cat); else [[ -f $src ]] || die "no such file: $src"; body=$(cat -- "$src"); fi
    [[ -n ${body//[[:space:]]/} ]] || die "the message is empty"
    (( ${#body} <= MAXBODY )) || die "message is ${#body} characters (limit $MAXBODY). Put long tables in a file and give its path."
    printf '%s\n' "$body"
}
pull() { g pull -q --rebase origin main 2>&1 | grep -v '^$' >&2; return "${PIPESTATUS[0]}"; }
commit() {  # commit "message"   (adds identity if the clone has none, and the optional trailer)
    local msg=$1 id=()
    [[ -n $(g config user.email) ]] || id=(-c "user.name=pulx-${BOARD_ROLE:-session}" -c "user.email=pulx-${BOARD_ROLE:-session}@users.noreply.github.com")
    [[ -n ${BOARD_COMMIT_TRAILER:-} ]] && msg=$(printf '%s\n\n%s' "$msg" "$BOARD_COMMIT_TRAILER")
    g ${id[@]+"${id[@]}"} commit -q -m "$msg"
}
push() {  # push, rebasing on top of anyone who pushed first
    local i
    for i in 1 2 3 4 5 6 7 8; do
        g push -q origin HEAD:main 2>/dev/null && return 0
        if ! pull; then
            g rebase --abort 2>/dev/null
            die "someone changed the same file at the same moment. Your commit is kept locally; run: git -C $B status"
        fi
        sleep $(( (RANDOM % 4) + 1 ))
    done
    die "push failed 8 times (network?). Your commit is kept locally; the next board.sh command will push it."
}

do_post() {
    local id=$1 state=$2 src=$3 body seq f
    checkid "$id"
    [[ " $STATES " == *" $state "* ]] || die "STATE must be one of: $STATES"
    body=$(readbody "$src") || exit 1
    pull || die "cannot reach GitHub"
    seq=$(cat "$B/.local/$id.seen" 2>/dev/null || echo 0)
    f=$B/items/$id/report.md
    mkdir -p "$B/items/$id"
    { printf 'seq: %s\nstate: %s\ndate: %s\nhost: %s\n---\n' "$seq" "$state" "$(now)" "$(hostname -s)"
      printf '%s\n' "$body"; } > "$f"
    g add "items/$id/report.md"
    commit "$id: report ($state, answers seq $seq)"
    push
    echo "Posted $id's report ($state, answers instruction $seq)."
    local nl; nl=$(printf '%s\n' "$body" | wc -l)
    (( nl > REPORT_LINES )) && echo "Note: this report is $nl lines. Aim for about 25 next time, with the detail in summary.txt (D150)."
    echo "Next: nothing. Don't start a board wait (D78): board_watch types into this window when an"
    echo "instruction arrives. If you're waiting for Slurm jobs, start ONE background"
    echo "'bash $B/board.sh jobwait JOBID1 JOBID2 ...' for all of the step's jobs, so their end wakes you once."
}

do_doc() {  # do_doc ID FILE...  -> copy docs-only text files into docs/<folder>/ and push
    local id=$1; shift
    checkid "$id"
    local dir="" pair f base size total=0
    for pair in $DOCS_ALLOWED; do [[ ${pair%%:*} == "$id" ]] && dir=${pair#*:}; done
    [[ -n $dir ]] || die "item $id has no docs folder on the board (CLAUDE.md lists who may write under docs/)"
    (( $# >= 1 )) || die "usage: board.sh doc ID FILE..."
    for f in "$@"; do
        [[ -f $f ]] || die "no such file: $f"
        base=$(basename -- "$f")
        [[ $base =~ ^[A-Za-z0-9][A-Za-z0-9._-]{0,80}\.(mmd|json|md|txt)$ ]] || die "$base: only .mmd .json .md .txt files with plain names"
        size=$(wc -c < "$f")
        (( size <= 200000 )) || die "$base is $size bytes (limit 200000)"
        total=$(( total + size ))
        grep -Iq . "$f" || die "$base is empty or not plain text"
        if grep -qE 'BEGIN [A-Z ]*PRIVATE KEY|gh[pousr]_[A-Za-z0-9]{20,}|AKIA[0-9A-Z]{16}' "$f"; then
            die "$base looks like it holds a secret"
        fi
    done
    (( total <= 1000000 )) || die "the files total $total bytes (limit 1000000)"
    pull || die "cannot reach GitHub"
    mkdir -p "$B/docs/$dir"
    for f in "$@"; do cp -- "$f" "$B/docs/$dir/$(basename -- "$f")"; done
    g add "docs/$dir"
    if g diff --cached --quiet; then echo "No change: docs/$dir already holds these files."; return 0; fi
    commit "$id: docs/$dir ($# file(s))"
    push
    echo "Put $# file(s) in docs/$dir on the board."
}

do_wait_fetch() { g fetch -q origin main 2>/dev/null; }
do_wait_take() { pull; }
do_wait() {
    local id=$1 mins=${2:-100} seen n start fails=0
    checkid "$id"
    [[ $mins =~ ^[0-9]+$ ]] || die "MINUTES must be a whole number"
    seen=$(cat "$B/.local/$id.seen" 2>/dev/null || echo 0)
    start=$SECONDS
    while :; do
        if locked do_wait_fetch; then fails=0; else
            fails=$((fails + 1)); (( fails == 3 )) && echo "board.sh: can't reach GitHub (3 tries); still trying" >&2
        fi
        n=$(seq_of origin/main "items/$id/next.md")
        if (( n > seen )); then
            locked do_wait_take || true
            echo "New instruction for $id (seq $n):"
            echo
            cat "$B/items/$id/next.md"
            echo "$n" > "$B/.local/$id.seen"
            echo
            echo "When you stop, post your report: bash $B/board.sh post $id STATE FILE"
            echo "Don't start another board wait afterwards (D78); board_watch will wake you."
            exit 0
        fi
        if (( SECONDS - start >= mins * 60 )); then
            echo "No new instruction for $id in $mins min. Don't start the wait again: since D78 (30 Nov,"
            echo "STANDING_RULES 15b), board_watch.sh types into your window when an instruction arrives."
            echo "Stop here. Each restarted wait cost a full turn of this conversation."
            exit 3
        fi
        sleep "$POLL"
    done
}

do_show() {
    local id=$1 f n
    checkid "$id"
    pull || echo "board.sh: can't reach GitHub; showing the local copy" >&2
    f=$B/items/$id/next.md
    if [[ -f $f ]]; then
        n=$(seq_of HEAD "items/$id/next.md"); cat "$f"; echo "$n" > "$B/.local/$id.seen"
        printf '\n---\n%s\n' "$RULES"
    else
        echo "(no instruction for $id yet)"
    fi
}

do_pending() {
    local d id r h done_h n=0
    pull || die "cannot reach GitHub"
    for d in "$B"/items/*/; do
        id=$(basename "$d"); r=$d/report.md
        [[ -f $r ]] || continue
        h=$(g hash-object "$r")
        done_h=$(head -n 1 "$d/handled" 2>/dev/null)
        [[ $h == "$done_h" ]] && continue
        printf '%-6s %-9s answers seq %-3s (latest instruction seq %s)  reported %s\n' "$id" \
            "$(field_of "$r" state)" "$(field_of "$r" seq)" "$(seq_of HEAD "items/$id/next.md")" "$(field_of "$r" date)"
        n=$((n + 1))
    done
    echo "$n pending"
}

mark_handled() {  # mark_handled ID -> stages items/ID/handled if there is a report
    local id=$1 r=$B/items/$1/report.md
    [[ -f $r ]] || return 0
    g hash-object "$r" > "$B/items/$id/handled"
    g add "items/$id/handled"
}

do_send() {
    local id=$1 auth=$2 src=$3 body rs ns new role=${BOARD_ROLE:-}
    checkid "$id"
    [[ $role =~ ^(dispatcher|overseer|alistair)$ ]] || die "set BOARD_ROLE to dispatcher, overseer or alistair"
    [[ -n ${auth//[[:space:]]/} ]] || die "AUTHORITY is required (a plan step such as 'plan 44.2', a DECISIONS entry such as 'D7', or 'Alistair')"
    body=$(readbody "$src") || exit 1
    pull || die "cannot reach GitHub"
    rs=$(seq_of HEAD "items/$id/report.md"); ns=$(seq_of HEAD "items/$id/next.md")
    new=$(( (rs > ns ? rs : ns) + 1 ))
    mkdir -p "$B/items/$id"
    { printf 'seq: %s\nfrom: %s\nauthority: %s\ndate: %s\n---\n' "$new" "$role" "$auth" "$(now)"
      printf '%s\n' "$body"; } > "$B/items/$id/next.md"
    g add "items/$id/next.md"
    mark_handled "$id"
    commit "$id: instruction seq $new ($role; $auth)"
    push
    echo "Sent $id instruction $new."
}

do_hold() {
    local id=$1 note=${2:-no instruction needed}
    checkid "$id"
    pull || die "cannot reach GitHub"
    [[ -f $B/items/$id/report.md ]] || die "$id has no report"
    mark_handled "$id"
    if g diff --cached --quiet; then echo "$id was already marked as dealt with."; return 0; fi
    commit "$id: report dealt with, nothing sent (${BOARD_ROLE:-?}: $note)"
    push
    echo "Marked $id's report as dealt with."
}

do_beat() {
    local role=$1
    [[ $role =~ ^(overseer|dispatcher)$ ]] || die "ROLE must be overseer or dispatcher"
    pull || die "cannot reach GitHub"
    mkdir -p "$B/heartbeat"
    printf '%s %s\n' "$(date -u +%s)" "$(now)" > "$B/heartbeat/$role"
    g add "heartbeat/$role"
    commit "heartbeat: $role"
    push
    echo "Heartbeat recorded for $role."
}

do_ages() {
    local f t d id
    pull || echo "board.sh: can't reach GitHub; local copy" >&2
    for f in "$B"/heartbeat/*; do
        [[ -f $f ]] || continue
        read -r t _ < "$f"
        printf 'heartbeat %-10s %s h ago\n' "$(basename "$f")" "$(awk -v a="$(date -u +%s)" -v b="$t" 'BEGIN{printf "%.1f", (a-b)/3600}')"
    done
    for d in "$B"/items/*/; do
        [[ -d $d ]] || continue
        id=$(basename "$d")
        printf '%-6s report: %-9s %-17s  instruction: seq %-3s %s\n' "$id" \
            "$(field_of "$d/report.md" state)" "$(field_of "$d/report.md" date)" \
            "$(field_of "$d/next.md" seq)" "$(field_of "$d/next.md" date)"
    done
}

do_gate() {
    local morning=${1:-} d id r h done_h n=0 why=() ns rs t age ob
    pull || { echo "WORK: can't reach GitHub"; return 0; }
    for d in "$B"/items/*/; do
        [[ -d $d ]] || continue
        id=$(basename "$d"); r=$d/report.md
        if [[ -f $r ]]; then
            h=$(g hash-object "$r"); done_h=$(head -n 1 "$d/handled" 2>/dev/null)
            [[ $h != "$done_h" ]] && n=$((n + 1))
        fi
        ns=$(seq_of HEAD "items/$id/next.md"); rs=$(field_of "$r" seq); [[ $rs =~ ^[0-9]+$ ]] || rs=0
        if (( ns > rs )); then
            t=$(g log -1 --format=%ct HEAD -- "items/$id/next.md" 2>/dev/null)
            age=$(( ($(date +%s) - ${t:-$(date +%s)}) / 3600 ))
            if (( age >= 3 )) && ! grep -q "$id: instruction $ns unanswered" "$B/STATUS.md" 2>/dev/null; then
                why+=("$id: instruction $ns unanswered for ${age} h, not yet in STATUS.md")
            fi
        fi
    done
    (( n )) && why=("$n report(s) pending" "${why[@]}")
    if [[ $morning == --morning ]]; then
        read -r ob _ < "$B/heartbeat/overseer" 2>/dev/null || ob=0
        n=$(g log --since="@$ob" --format=%s 2>/dev/null | grep -cE ': report \(|instruction seq .*\(dispatcher' || true)
        (( n )) && why+=("$n report(s) or dispatcher instruction(s) since the overseer last ran")
    fi
    if (( ${#why[@]} == 0 )); then echo "QUIET"; else echo "WORK"; printf '  %s\n' "${why[@]}"; fi
}

do_jobwait() {  # do_jobwait JOBID... [MINUTES]: one wake-up when every job has left the queue (D150)
    local mins=600 start=$SECONDS jobs=() a left
    for a in "$@"; do
        if [[ $a =~ ^[0-9]{1,5}$ && ${#jobs[@]} -gt 0 && $a == "${*: -1}" ]]; then mins=$a
        elif [[ $a =~ ^[0-9]+(_[0-9]+)?$ ]]; then jobs+=("$a")
        else die "JOBID must be a Slurm job ID (got '$a')"; fi
    done
    (( ${#jobs[@]} )) || die "usage: board.sh jobwait JOBID... [MINUTES]"
    command -v squeue >/dev/null || die "squeue isn't available here"
    while :; do
        left=()
        for a in "${jobs[@]}"; do [[ -n $(squeue -h -j "$a" 2>/dev/null) ]] && left+=("$a"); done
        (( ${#left[@]} )) || break
        if (( SECONDS - start >= mins * 60 )); then
            echo "Still queued or running after $mins min: ${left[*]}. Start jobwait again for them if you need it."
            exit 3
        fi
        sleep 120
    done
    if (( ${#jobs[@]} == 1 )); then echo "Job ${jobs[0]} has left the queue:"; else echo "All ${#jobs[@]} jobs have left the queue:"; fi
    sacct -X -n -j "$(IFS=,; echo "${jobs[*]}")" --format=JobID,State,Elapsed,AllocCPUS 2>/dev/null || echo "(sacct gave nothing)"
    echo "Check the outputs. Post one report for the step: bash $B/board.sh post ID STATE FILE"
}

cmd=${1:-}; shift || true
case $cmd in
    post)    (( $# == 3 )) || die "usage: board.sh post ID STATE FILE|-"; locked do_post "$@" ;;
    wait)    (( $# >= 1 )) || die "usage: board.sh wait ID [MINUTES]"; do_wait "$@" ;;
    show)    (( $# == 1 )) || die "usage: board.sh show ID"; locked do_show "$1" ;;
    doc)     (( $# >= 2 )) || die "usage: board.sh doc ID FILE..."; locked do_doc "$@" ;;
    pending) locked do_pending ;;
    send)    (( $# == 3 )) || die "usage: board.sh send ID AUTHORITY FILE|-"; locked do_send "$@" ;;
    hold)    (( $# >= 1 )) || die "usage: board.sh hold ID [NOTE]"; locked do_hold "$1" "${2:-}" ;;
    beat)    (( $# == 1 )) || die "usage: board.sh beat ROLE"; locked do_beat "$1" ;;
    ages)    locked do_ages ;;
    log)     (( $# == 1 )) || die "usage: board.sh log ID"; checkid "$1"; g log --date=format:'%d %b %H:%M' --format='%h %ad  %s' -- "items/$1" | head -n 30 ;;
    sync)    locked pull && echo "Board up to date." ;;
    jobwait) (( $# >= 1 )) || die "usage: board.sh jobwait JOBID... [MINUTES]"; do_jobwait "$@" ;;
    gate)    locked do_gate "${1:-}" ;;
    *)       sed -n '/^set -u$/q;2,$p' "${BASH_SOURCE[0]}"; exit 1 ;;
esac
