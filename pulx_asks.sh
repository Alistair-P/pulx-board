#!/usr/bin/env bash
# pulx_asks.sh: what is waiting for Alistair's yes, laid out for a quick look from a phone.
#
#   bash ~/pulx-board/pulx_asks.sh          the list (the board's, then what's on screen)
#   bash ~/pulx-board/pulx_asks.sh index W  print the tmux index of window W (used by `pulx W`)
#
# It reads two places:
#   1. the board's STATUS.md "Waiting at your terminals" (after a pull), which names each ask's
#      window, exact command and core-h;
#   2. each window's screen, for a permission question or a yes/no question about a job or deletion.
# It only reads; it never types into a window.
set -u
B=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
SESS=${ZSQW_TMUX:-pulx}

if [[ ${1:-} == index ]]; then
    tmux list-windows -t "$SESS" -F '#{window_index} #{window_name}' 2>/dev/null |
        awk -v n="${2:-}" '$2 == n { print $1; exit }'
    exit 0
fi

bash "$B/board.sh" sync >/dev/null 2>&1 || echo "(couldn't pull the board; showing the local copy)"
echo "BOARD: waiting at your terminals"
awk '/^## Waiting at your terminals/ { f = 1; next } /^## / { f = 0 } f && NF' "$B/STATUS.md" | sed 's/^/ /'
echo

if ! tmux has-session -t "$SESS" 2>/dev/null; then
    echo "SCREENS: no tmux session '$SESS' on $(hostname -s). Run pulx to reach it."
    exit 0
fi
echo "SCREENS ($(hostname -s)):"
n=0
while read -r idx w; do
    screen=$(tmux capture-pane -p -t "$SESS:$idx" -S -40 2>/dev/null)
    [[ -n $screen ]] || continue
    if grep -qiE 'esc to interrupt' <<<"$screen"; then
        continue                                    # working, so not waiting
    fi
    if grep -qE 'Do you want to|❯ *1\.|[0-9]\. Yes|Yes, and don.t ask' <<<"$screen"; then
        what="a permission question"
    elif tail -n 25 <<<"$screen" | grep -qiE '(sbatch|delet|rm -|remove).*\?|yes to|your yes|in this terminal'; then
        what="probably asking for your yes"
    else
        continue
    fi
    n=$((n + 1))
    echo " [$w] $what:"
    tail -n 25 <<<"$screen" | grep -E 'sbatch|delet|rm |Do you want|❯|^ *[0-9]\. |yes' | tail -n 4 |
        cut -c1-110 | sed 's/^ */    /'
done < <(tmux list-windows -t "$SESS" -F '#{window_index} #{window_name}')
(( n )) || echo " none"
echo
if [[ -f $B/lrun.py ]]; then python3 "$B/lrun.py" status 2>/dev/null | sed 's/^/ /'; echo; fi
echo "Open a window: pulx <name>   (e.g. pulx 44). Answer there, then Ctrl-b d to leave."
