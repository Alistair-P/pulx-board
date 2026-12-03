#!/usr/bin/env bash
# pulx_window.sh: close an idle PULX session's window, or reopen a closed one (used by `pulx close`
# and `pulx reopen`).
#
#   bash ~/pulx-board/pulx_window.sh close ID    types /exit into window ID, but only if Claude there is
#                                               idle (not working, no question on screen); then closes
#                                               the window. The conversation stays on disk.
#   bash ~/pulx-board/pulx_window.sh reopen ID   reopens ID's saved conversation (from
#                                               ~/pulx_last_restore.txt) in a new window, in the folder
#                                               it was started in.
set -u
SESS=${ZSQW_TMUX:-pulx}
B=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
SAVED=${PULX_SAVED:-$HOME/pulx_last_restore.txt}
HIGH=" 27 47 49 50 "              # effort high; everything else medium (Alistair's settings, 30 Nov; 49, 50 added 3 Dec)
SONNET=" merge 11 "               # these run on Sonnet (Alistair, 30 Nov); the rest on the default model
what=${1:-}; id=${2:-}
if [[ ! $what =~ ^(close|reopen)$ || ! $id =~ ^[a-z0-9][a-z0-9-]{0,19}$ ]]; then
    echo "usage: pulx close ID   |   pulx reopen ID"; exit 2
fi
tmux has-session -t "$SESS" 2>/dev/null || { echo "No tmux session '$SESS' on $(hostname -s)."; exit 1; }
idx=$(bash "$B/pulx_asks.sh" index "$id")
shell_only() { [[ $(tmux display-message -p -t "$SESS:$1" '#{pane_current_command}' 2>/dev/null) =~ ^-?(bash|zsh|sh|tcsh|ksh)$ ]]; }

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
if [[ -z $line ]]; then
    echo "No saved conversation for $id in $SAVED. Find it with: python3 ~/restore_sessions.py --pick $id=<id start>"
    exit 1
fi
IFS=$'\t' read -r _ sid cwd <<<"$line"
[[ -d $cwd ]] || { echo "Its folder $cwd no longer exists."; exit 1; }
effort=medium; [[ $HIGH == *" $id "* ]] && effort=high
model=""; [[ $SONNET == *" $id "* ]] && model=" --model sonnet"
tmux new-window -d -t "$SESS" -n "$id" -c "$cwd"
idx=$(bash "$B/pulx_asks.sh" index "$id")
tmux send-keys -t "$SESS:$idx" "claude-b --resume $sid --effort $effort$model" Enter
echo "Reopened $id (conversation ${sid:0:8}, effort $effort${model:+, Sonnet}) in $cwd."
echo "Its latest board instruction: bash ~/pulx-board/board.sh show $id"
