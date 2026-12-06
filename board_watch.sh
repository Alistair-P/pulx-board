#!/usr/bin/env bash
# board_watch.sh: wakes a PULX session when it has a board instruction, and compacts idle ones.
#
# Since D78 (30 Nov) sessions keep no background "board.sh wait": every timed-out wait cost a full
# turn of a long conversation. This script, running outside Claude in its own tmux window, is what
# wakes a session instead, so an idle session costs nothing. Every few minutes it pulls the board,
# and for each tmux window named after a board ID (merge, 11, 38, ...):
#   1. Instruction waiting: next.md's seq is above the seq that session last read (.local/ID.seen),
#      and it has waited WATCH_GRACE minutes. If Claude is running there, idle and not showing a
#      question, it types one line asking the session to read and carry out the instruction. It
#      nudges the same instruction at most 3 times, 30 minutes apart, then logs that Alistair is needed.
#   2. Otherwise, compaction (WATCH_COMPACT=1): if the window's screen hasn't changed for
#      WATCH_COMPACT_IDLE minutes, the session isn't working, isn't showing a question or waiting for
#      Alistair's yes (an ask in the last 40 lines), and it has posted a board report since its last
#      compaction, it types /compact with a note of what to keep, including D150's rule: report once per
#      step, with one jobwait for all of its jobs. That makes the next wake-up cheap. Once per report.
# It never types into a window that is working or showing a question.
#
# Usage: bash ~/pulx-board/board_watch.sh [--once] [--dry-run]
#   start it:  tmux new-window -d -t pulx -n watch 'bash ~/pulx-board/board_watch.sh'
#   restart it after a board update:  tmux kill-window -t pulx:watch; then the line above
#   --once      one pass, then exit;   --dry-run   say what it would type, type nothing
# Environment: BOARD_DIR (default: this script's folder), ZSQW_TMUX (session, default pulx),
#   WATCH_EVERY (seconds between passes, default 300), WATCH_GRACE (minutes, default 3),
#   WATCH_COMPACT (1 or 0, default 1), WATCH_COMPACT_IDLE (minutes, default 40).
set -u
B=${BOARD_DIR:-$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)}
SESS=${ZSQW_TMUX:-pulx}
EVERY=${WATCH_EVERY:-300}
GRACE=${WATCH_GRACE:-3}
COMPACT=${WATCH_COMPACT:-1}
CIDLE=${WATCH_COMPACT_IDLE:-40}
MAXNUDGE=3
GAP=1800
QUESTION='Do you want to|❯ *1\.|[0-9]\. Yes|Yes, and don.t ask'
ASKING='yes to|your yes|in this terminal|Alistair[,:]|Alistair.s (yes|choice|call|answer)|NEEDS YOU|sbatch .*\?|\? *\(recommend'
ASKLINES=40                       # how far up the screen to look for an ask waiting for Alistair
once=0; dry=0
for a in "$@"; do
    case $a in --once) once=1 ;; --dry-run) dry=1 ;; *) echo "unknown option $a"; exit 1 ;; esac
done
LOG=$B/.local/watch.log
mkdir -p "$B/.local"
log() { printf '%s %s\n' "$(date '+%d %b %H:%M')" "$*" | tee -a "$LOG"; }
note() {  # note <id> <seq> <key> <message>: log a repeating condition at most once an hour
    local f=$B/.local/watchnote_$1 last key=$2:$3 t ok=0
    if [[ -f $f ]]; then read -r last t < "$f"; [[ $last == "$key" ]] && (( $(date +%s) - t < 3600 )) && ok=1; fi
    (( ok )) && return 0
    echo "$key $(date +%s)" > "$f"
    log "$4"
}

seq_of() {  # seq_of <rev> <path>
    local s
    s=$(git -C "$B" show "$1:$2" 2>/dev/null | sed -n '1,8s/^seq: *\([0-9][0-9]*\).*/\1/p' | head -n 1)
    echo "${s:-0}"
}

pane_has_claude() {  # is Claude running anywhere under this pane's shell (directly or via a wrapper)?
    local root
    root=$(tmux display-message -p -t "$1" '#{pane_pid}' 2>/dev/null) || return 1
    [[ -n $root ]] || return 1
    ps -e -o pid=,ppid=,comm=,args= 2>/dev/null | awk -v r="$root" '
        { pid = $1; ppid = $2; comm = $3; $1 = $2 = $3 = ""; P[pid] = ppid; C[pid] = comm; A[pid] = $0 }
        END {
            for (p in P) {
                q = p; d = 0
                while (q != r && (q in P) && d < 64) { q = P[q]; d++ }
                if (q != r) continue
                if (C[p] == "claude" || C[p] == "claude-b" || (C[p] == "node" && A[p] ~ /claude/)) found = 1
            }
            exit !found
        }'
}

type_line() {  # type_line <target> <text>
    tmux send-keys -t "$1" -l "$2"
    sleep 0.5
    tmux send-keys -t "$1" Enter
}

maybe_compact() {  # maybe_compact <id> <target> <screen>
    local id=$1 tgt=$2 screen=$3 now h st oh since lastc rep
    now=$(date +%s)
    h=$(printf '%s' "$screen" | md5sum | cut -c1-16)
    st=$B/.local/screen_$id
    oh=""; since=$now
    [[ -f $st ]] && read -r oh since < "$st"
    if [[ $h != "$oh" ]]; then echo "$h $now" > "$st"; return; fi   # the screen changed: not idle yet
    (( now - since >= CIDLE * 60 )) || return
    grep -qiE 'esc to interrupt' <<<"$screen" && return
    grep -qE "$QUESTION" <<<"$screen" && return
    tail -n "$ASKLINES" <<<"$screen" | grep -qiE "$ASKING" && return  # waiting for Alistair's answer
    rep=$(git -C "$B" log -1 --format=%ct HEAD -- "items/$id/report.md" 2>/dev/null)
    lastc=$(cat "$B/.local/compacted_$id" 2>/dev/null || echo 0)
    [[ -n $rep ]] && (( rep > lastc )) || return                        # nothing new since the last compaction
    pane_has_claude "$tgt" || return
    local msg="/compact Keep what you need to carry on: your board ID and item, the latest board instruction and how far you got, anything waiting for Alistair (with exact commands), open questions, running job IDs, and the paths and commits in use. Also keep D150's rule: post one board report per step (in the same turn as its sbatch, then once when all its jobs have ended, using one board.sh jobwait for all the job IDs), of about 25 lines."
    if (( dry )); then
        log "$id: WOULD COMPACT (idle $(( (now - since) / 60 )) min, report newer than last compaction)"
    else
        type_line "$tgt" "$msg"
        echo "$now" > "$B/.local/compacted_$id"
        log "$id: compacted (idle $(( (now - since) / 60 )) min)"
    fi
}

pass() {
    tmux has-session -t "$SESS" 2>/dev/null || { log "no tmux session '$SESS' on $(hostname -s)"; return; }
    bash "$B/board.sh" sync >/dev/null 2>&1 || note all 0 pull "couldn't pull the board; using the local copy"
    local now idx id n seen t age screen tgt st sseq scount slast msg
    now=$(date +%s)
    # Address windows by index: a window named "11" must not be confused with window number 11.
    while read -r idx id; do
        [[ $id =~ ^[a-z0-9][a-z0-9-]{0,19}$ && -d $B/items/$id ]] || continue
        tgt="$SESS:$idx"
        screen=$(tmux capture-pane -p -t "$tgt" -S -25 2>/dev/null)
        n=$(seq_of HEAD "items/$id/next.md")
        seen=$(cat "$B/.local/$id.seen" 2>/dev/null || echo 0)
        if (( n <= seen )); then
            (( COMPACT )) && maybe_compact "$id" "$tgt" "$screen"
            continue
        fi
        t=$(git -C "$B" log -1 --format=%ct HEAD -- "items/$id/next.md" 2>/dev/null)
        age=$(( (now - ${t:-$now}) / 60 ))
        (( age >= GRACE )) || continue
        if ! pane_has_claude "$tgt"; then
            note "$id" "$n" noclaude "$id: instruction $n unread for $age min, but no Claude is running in that window"
            continue
        fi
        if grep -qiE 'esc to interrupt' <<<"$screen"; then
            continue            # working; nudge once it is idle
        fi
        if grep -qE "$QUESTION" <<<"$screen"; then
            note "$id" "$n" perm "$id: instruction $n unread, but the window shows a permission question; left alone"
            continue
        fi
        st=$B/.local/watch_$id
        sseq=0; scount=0; slast=0
        [[ -f $st ]] && read -r sseq scount slast < "$st"
        if [[ $sseq != "$n" ]]; then scount=0; slast=0; fi
        if (( scount >= MAXNUDGE )); then
            (( scount == MAXNUDGE )) && log "$id: instruction $n still unread after $MAXNUDGE nudges; Alistair needed"
            echo "$n $((MAXNUDGE + 1)) $slast" > "$st"
            continue
        fi
        (( now - slast >= GAP )) || continue
        if [[ $id == merge ]]; then msg="PULX board, merge session:"; else msg="PULX board, item $id:"; fi
        msg+=" board instruction $n is waiting. Run bash ~/pulx-board/board.sh show $id and carry it out."
        msg+=" If you were interrupted mid-edit, check for half-finished changes first."
        msg+=" Don't start a background board wait (D78); this watcher will type here when the next one comes."
        if (( dry )); then
            log "$id: WOULD NUDGE (instruction $n, unread $age min): $msg"
        else
            type_line "$tgt" "$msg"
            log "$id: nudged (instruction $n, unread $age min, nudge $((scount + 1)) of $MAXNUDGE)"
            echo "$n $((scount + 1)) $now" > "$st"
        fi
    done < <(tmux list-windows -t "$SESS" -F '#{window_index} #{window_name}' 2>/dev/null)
}

log "board_watch started on $(hostname -s): session $SESS, every $EVERY s, grace $GRACE min, compact $( ((COMPACT)) && echo "after $CIDLE min idle" || echo off)$( ((dry)) && echo ', dry run')"
while :; do
    pass
    (( once )) && break
    sleep "$EVERY"
done
