#!/usr/bin/env bash
# pulx_window.sh: PULX session windows (used by `pulx close`, `pulx reopen`, `pulx new`, `pulx kick`,
# `pulx list` and `pulx menu`).
#
#   bash ~/pulx-board/pulx_window.sh close ID    types /exit into window ID, but only if Claude there is
#                                               idle (not working, no question on screen); then closes
#                                               the window. The conversation stays on disk.
#   bash ~/pulx-board/pulx_window.sh reopen ID   reopens ID's saved conversation (from
#                                               ~/pulx_last_restore.txt, else ID's latest conversation as
#                                               restore_sessions.py --find picks it) in a new window, in
#                                               the folder it was started in. If that worktree folder
#                                               was removed, it is recreated EMPTY so the conversation
#                                               can resume, and the session is told to work elsewhere.
#   bash ~/pulx-board/pulx_window.sh new ID [WT] [EFFORT]
#                                               starts a NEW session for item ID: makes its worktree
#                                               <root>_WT from main (WT defaults to the wt_ name in the
#                                               item's board instruction, else wt_itemID; an existing
#                                               worktree is reused), opens window ID there, starts
#                                               claude-b, and sends the start message (as kick does).
#   bash ~/pulx-board/pulx_window.sh kick ID     types the start message into window ID once Claude is
#                                               ready: "You are PULX session #ID. Run board.sh show ID ..."
#                                               It stops if a question is on screen (e.g. trusting a
#                                               new folder): answer it, then run kick again.
#   bash ~/pulx-board/pulx_window.sh list        the windows, each with its board state.
#   bash ~/pulx-board/pulx_window.sh wt ID       print the worktree name `new` would use for ID.
set -u
SESS=${ZSQW_TMUX:-pulx}
B=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
SAVED=${PULX_SAVED:-$HOME/pulx_last_restore.txt}
HIGH=" 27 47 49 50 "              # effort high; everything else medium (Alistair's settings, 30 Nov; 49, 50 added 3 Dec)
SONNET=" merge 11 "               # these run on Sonnet (Alistair, 30 Nov); the rest on the default model
ROOT=${PULX_ROOT:-/cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting}
QUESTION_RE='Do you trust|Do you want to|Yes, proceed|❯ *1\.|[0-9]\. Yes|Yes, and don.t ask'
READY_RE='\? for shortcuts|bypass permissions on|│ > '
what=${1:-}; id=${2:-}
default_wt() {  # the wt_ name in the item's latest board instruction, else wt_item<ID>
    local w
    w=$(grep -oE '(^|[^A-Za-z0-9_])wt_[A-Za-z0-9-]+' "$B/items/$1/next.md" 2>/dev/null | head -n 1 | sed 's/^[^w]*//')
    echo "${w:-wt_item$1}"
}
if [[ $what == list ]]; then
    tmux has-session -t "$SESS" 2>/dev/null || { echo "No tmux session '$SESS' on $(hostname -s)."; exit 1; }
    ages=$(bash "$B/board.sh" ages 2>/dev/null)
    tmux list-windows -t "$SESS" -F '#{window_index} #{window_name}' | while read -r i n; do
        st=$(awk -v n="$n" '$1 == n { $1 = ""; print; exit }' <<<"$ages")
        printf '  %-3s %-7s %s\n' "$i" "$n" "${st:-(no board item)}"
    done
    exit 0
fi
if [[ ! $what =~ ^(close|reopen|new|kick|wt)$ || ! $id =~ ^[a-z0-9][a-z0-9-]{0,19}$ ]]; then
    echo "usage: pulx close ID | pulx reopen ID | pulx new ID [WORKTREE] [EFFORT] | pulx kick ID | pulx list"; exit 2
fi
if [[ $what == wt ]]; then default_wt "$id"; exit 0; fi
tmux has-session -t "$SESS" 2>/dev/null || { echo "No tmux session '$SESS' on $(hostname -s)."; exit 1; }
idx=$(bash "$B/pulx_asks.sh" index "$id")
shell_only() { [[ $(tmux display-message -p -t "$SESS:$1" '#{pane_current_command}' 2>/dev/null) =~ ^-?(bash|zsh|sh|tcsh|ksh)$ ]]; }

kick() {  # kick <window index> [message]: type the start message (or the given one) once Claude is ready
    local i=$1 screen msg n
    msg=${2:-"You are PULX session #$id. Run \`bash ~/pulx-board/board.sh show $id\` and carry out the instruction."}
    for n in $(seq 1 90); do
        screen=$(tmux capture-pane -p -t "$SESS:$i" 2>/dev/null | grep -v '^[[:space:]]*$' | tail -n 15)
        if grep -qE "$READY_RE" <<<"$screen"; then          # Claude's empty input box is showing
            tmux send-keys -t "$SESS:$i" -l "$msg"; sleep 0.5; tmux send-keys -t "$SESS:$i" Enter
            echo "Sent the start message to $id."
            return 0
        fi
        if grep -qE "$QUESTION_RE" <<<"$screen"; then
            echo "$id is showing a question (a new folder asks whether to trust it). Answer it there (pulx $id), then run: pulx kick $id"
            return 1
        fi
        sleep 1
    done
    echo "Claude didn't look ready in window $id after 90 s. Have a look (pulx $id), then run: pulx kick $id"
    return 1
}

if [[ $what == kick ]]; then
    [[ -n $idx ]] || { echo "No window named '$id'."; exit 1; }
    kick "$idx"; exit $?
fi

if [[ $what == new ]]; then
    [[ -z $idx ]] || { echo "$id already has a window (pulx $id). To start its saved conversation instead: pulx reopen $id"; exit 1; }
    [[ -d $ROOT/.git || -f $ROOT/.git ]] || { echo "No git repository at $ROOT."; exit 1; }
    wt=${3:-$(default_wt "$id")}
    [[ $wt =~ ^wt_[A-Za-z0-9-]{1,40}$ ]] || { echo "Worktree name '$wt' must look like wt_name (letters, digits, -)."; exit 1; }
    path=${ROOT}_$wt; branch=${wt#wt_}
    effort=${4:-}; [[ -z $effort ]] && { effort=medium; [[ $HIGH == *" $id "* ]] && effort=high; }
    [[ $effort =~ ^(low|medium|high)$ ]] || { echo "Effort must be low, medium or high."; exit 1; }
    model=""; [[ $SONNET == *" $id "* ]] && model=" --model sonnet"
    if [[ -d $path ]]; then
        echo "Using the existing worktree $path ($(git -C "$path" branch --show-current 2>/dev/null || echo '?'))."
    else
        git -C "$ROOT" rev-parse -q --verify refs/heads/main >/dev/null || { echo "No main branch in $ROOT."; exit 1; }
        if git -C "$ROOT" rev-parse -q --verify "refs/heads/$branch" >/dev/null; then
            echo "Branch $branch exists; making a worktree for it at $path."
            git -C "$ROOT" worktree add "$path" "$branch" || exit 1
        else
            echo "Making worktree $path on a new branch $branch from main ($(git -C "$ROOT" rev-parse --short main))."
            git -C "$ROOT" worktree add "$path" -b "$branch" main || exit 1
        fi
    fi
    tmux new-window -d -t "$SESS" -n "$id" -c "$path"
    idx=$(bash "$B/pulx_asks.sh" index "$id")
    tmux send-keys -t "$SESS:$idx" "claude-b --effort $effort$model" Enter
    echo "Started window $id in $path (effort $effort${model:+, Sonnet}). Waiting for Claude..."
    kick "$idx"
    exit 0
fi

if [[ $what == close ]]; then
    [[ -n $idx ]] || { echo "No window named '$id'."; exit 1; }
    screen=$(tmux capture-pane -p -t "$SESS:$idx" -S -25 2>/dev/null)
    if grep -qiE 'esc to interrupt' <<<"$screen"; then
        echo "$id is working right now; not closing it."; exit 1
    fi
    if grep -qE 'Do you want to|❯ *1\.|[0-9]\. Yes|Yes, and don.t ask' <<<"$screen"; then
        echo "$id is showing a question; answer it first."; exit 1
    fi
    if ! shell_only "$idx"; then
        tmux send-keys -t "$SESS:$idx" -l "/exit"
        sleep 0.5
        tmux send-keys -t "$SESS:$idx" Enter
        for _ in $(seq 1 30); do shell_only "$idx" && break; sleep 1; done
    fi
    if shell_only "$idx"; then
        tmux kill-window -t "$SESS:$idx"
        echo "Closed $id. Its conversation is kept; reopen it with: pulx reopen $id"
    else
        echo "Sent /exit to $id, but it hasn't exited yet. Have a look: pulx $id"; exit 1
    fi
    exit 0
fi

# reopen
[[ -z $idx ]] || { echo "$id already has a window (pulx $id)."; exit 1; }
line=$(awk -F'\t' -v k="$id" '$1 == k' "$SAVED" 2>/dev/null | tail -n 1)
if [[ -z $line ]]; then   # not opened by the last restore: look it up in the saved conversations
    RESTORE=${PULX_RESTORE:-$ROOT/restore_sessions.py}
    echo "$id isn't in $SAVED; looking for its latest conversation..."
    line=$(python3 "$RESTORE" --find "$id") || {
        echo "Found none. See the candidates with: pulx --check  (then add ITEM=<id start> to PULX_PICK in ~/.pulx_bashrc)"
        exit 1; }
    printf '%s\n' "$line" >> "$SAVED"
fi
IFS=$'\t' read -r _ sid cwd <<<"$line"
placeholder=0
if [[ ! -d $cwd ]]; then
    # A conversation resumes only from the folder it was started in. When that worktree was removed (e.g. by a
    # cleanup), recreate it EMPTY so the conversation can resume, and tell the session to work elsewhere
    # (Alistair, 10 Dec). Only for worktree folders next to the root, never anything else.
    if [[ $cwd == "${ROOT}_wt_"* && -d $(dirname "$cwd") && ! -e $cwd ]]; then
        mkdir "$cwd" || { echo "Its folder $cwd no longer exists, and I couldn't recreate it."; exit 1; }
        placeholder=1
        echo "Its folder $cwd no longer existed: recreated it EMPTY, only so the conversation can resume."
    else
        echo "Its folder $cwd no longer exists (not a worktree folder next to $ROOT, so I won't recreate it)."; exit 1
    fi
fi
effort=medium; [[ $HIGH == *" $id "* ]] && effort=high
model=""; [[ $SONNET == *" $id "* ]] && model=" --model sonnet"
tmux new-window -d -t "$SESS" -n "$id" -c "$cwd"
idx=$(bash "$B/pulx_asks.sh" index "$id")
tmux send-keys -t "$SESS:$idx" "claude-b --resume $sid --effort $effort$model" Enter
echo "Reopened $id (conversation ${sid:0:8}, effort $effort${model:+, Sonnet}) in $cwd."
if (( placeholder )); then
    kick "$idx" "Your launch folder $cwd was removed in a cleanup and has been recreated EMPTY, only so this conversation could resume. Don't work or write there. Work in your current worktree if it still exists (bring it up to main if your instruction needs it), else make a new one from main. Then run \`bash ~/pulx-board/board.sh show $id\` and carry out the instruction."
else
    echo "Its latest board instruction: bash ~/pulx-board/board.sh show $id"
fi
