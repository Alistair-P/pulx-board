# --- PULX: get back to the survey sessions with one command ------------------------------------
# Install once on COSMA (it copies this file, so later board changes never run in your shell
# unless you copy again):
#   cp ~/pulx-board/pulx_bashrc.sh ~/.pulx_bashrc
#   grep -q pulx_bashrc ~/.bashrc || echo '[ -f ~/.pulx_bashrc ] && . ~/.pulx_bashrc' >> ~/.bashrc
# then open a new shell. This definition replaces any older pulx in ~/.bashrc, because it loads later.
#
#   pulx          attach to the "pulx" tmux session: here, or on the login node that holds it.
#                 If it's gone everywhere, restore every item's conversation, then attach.
#   pulx asks     what's waiting for your yes: the board's list, then what each window shows.
#   pulx 44       attach straight to window 44 (or merge, 15, ...). Ctrl-b d to leave.
#   pulx close 27 close an idle session's window (refuses if it is working or showing a question).
#                 Its conversation stays on disk.
#   pulx reopen 27  reopen a closed session's conversation in a new window (from the last restore's
#                 list, else its latest conversation, found the way a restore finds it).
#   pulx new 48   start a NEW session for item 48: its own worktree from main (named as in its board
#                 instruction), a window named 48 there, Claude, and the start message.
#   pulx kick 48  send the start message to window 48 (if Claude was asking a question at first).
#   pulx list     the windows, each with its board state.
#   pulx menu     (or pm) a menu for all of the above.
#   pulx help     (or -h, --help) this list of options.
#   pulx --check  show what a restore would open, and open nothing.
# Edit PULX_SKIP and PULX_PICK below as items finish or conversations change.
export PULX_HOME=/cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting   # restore script and saved node file
export PULX_RESTORE=${PULX_RESTORE:-$PULX_HOME/restore_sessions.py}
PULX_SKIP="8 11 12 13 25 31 36 39 40 41 45 49 50"   # finished or paused items (11, 49, 50 added 10 Dec) (45 is #42's conversation;
                                           # 13 and 41 are paused: pulx reopen 13, and so on)
PULX_PICK="merge=eadb4f1b 42=615b52a3"    # conversations the script can't place by itself
PULX_ASKS=${PULX_ASKS:-$HOME/pulx-board/pulx_asks.sh}       # the window scripts stay in the board repo
PULX_WINDOW=${PULX_WINDOW:-$HOME/pulx-board/pulx_window.sh}

_pulx_node() {   # prints "here" if the session is on this node, else the node that has it, else nothing
    local sess=pulx node
    if tmux has-session -t "$sess" 2>/dev/null; then echo here; return; fi
    node=$(cat "$PULX_HOME/.pulx_node" 2>/dev/null)
    if [[ -n $node && $node != "$(hostname -s)" ]] &&
       ssh -o BatchMode=yes -o ConnectTimeout=5 "$node" "tmux has-session -t $sess" 2>/dev/null; then
        echo "$node"
    fi
}

pulx() {
    local sess=pulx here where idx args=() x
    here=$(hostname -s)
    for x in $PULX_SKIP; do args+=(--skip "$x"); done
    for x in $PULX_PICK; do args+=(--pick "$x"); done
    case ${1:-} in
        --check) python3 "$PULX_RESTORE" "${args[@]}"; return ;;
        asks)
            where=$(_pulx_node)
            if [[ $where == here || -z $where ]]; then bash "$PULX_ASKS"
            else ssh -t "$where" "bash $PULX_ASKS"; fi
            return ;;
        close|reopen|new|kick|list|wt)
            where=$(_pulx_node)
            if [[ $where == here || -z $where ]]; then bash "$PULX_WINDOW" "$@"
            else ssh -t "$where" "bash $PULX_WINDOW $*"; fi
            return ;;
        menu|m) _pulx_menu; return ;;
        help|-h|--help) _pulx_help; return ;;
    esac
    where=$(_pulx_node)
    if [[ -n ${1:-} ]]; then                     # a window by name: find its index (names like 11 aren't indexes)
        if [[ $where == here ]]; then idx=$(bash "$PULX_ASKS" index "$1")
        elif [[ -n $where ]]; then idx=$(ssh -o BatchMode=yes "$where" "bash $PULX_ASKS index $1")
        fi
        if [[ -z ${idx:-} ]]; then echo "No window named '$1' in the pulx session."; return 1; fi
    fi
    local target=$sess${idx:+:$idx}
    if [[ $where == here ]]; then
        echo "$here" > "$PULX_HOME/.pulx_node"
        if [[ -n ${TMUX:-} ]]; then tmux switch-client -t "$target"; else tmux attach -t "$target"; fi
        return
    fi
    if [[ -n $where ]]; then
        echo "The PULX sessions are on $where; connecting there."
        ssh -t "$where" "tmux attach -t $target"
        return
    fi
    echo "No PULX tmux session on $here or the saved node. Restoring the conversations here."
    python3 "$PULX_RESTORE" "${args[@]}" --open || return
    echo "$here" > "$PULX_HOME/.pulx_node"
    if [[ -n ${TMUX:-} ]]; then tmux switch-client -t "$sess"; else tmux attach -t "$sess"; fi
}
_pulx_help() {
    cat <<'HELP'
pulx                  attach to the "pulx" tmux session (here, or on the login node that has it);
                      if it's gone everywhere, restore every item's conversation, then attach.
pulx ID               attach straight to window ID (44, merge, 15, ...). Ctrl-b d to leave.
pulx asks             what's waiting for your yes: the board's list, then what each window shows.
pulx list             the windows, each with its board state.
pulx close ID         close an idle session's window (refuses if it's working or asking a question).
                      Its conversation stays on disk.
pulx reopen ID        reopen ID's conversation in a new window (from the last restore's list,
                      else ID's latest conversation).
pulx new ID [WT] [EFFORT]
                      start a NEW session for item ID: worktree <root>_WT from main (default: the
                      wt_ name in its board instruction, else wt_itemID), window ID, Claude, start message.
pulx kick ID          send the start message to window ID (if Claude was asking a question at first).
pulx menu   (or pm)   a numbered menu for all of the above.
pulx --check          show what a restore would open (and the runner-up per item); opens nothing.
pulx help             this list.
HELP
    echo
    echo "Left out of a restore (PULX_SKIP): $PULX_SKIP"
    echo "Placed by hand (PULX_PICK):        $PULX_PICK"
    echo "Edit both in ~/.pulx_bashrc, then open a new shell (or: source ~/.pulx_bashrc)."
}
_pulx_menu() {
    local c id ids w wt eff
    bash ~/pulx-board/board.sh sync >/dev/null 2>&1
    while true; do
        echo
        echo "PULX: what would you like to do?"
        echo "  1) attach to the sessions               5) list windows and their board state"
        echo "  2) start a NEW item (worktree + window)  6) what's waiting for my yes"
        echo "  3) reopen a closed session               7) send the start message to a window"
        echo "  4) close idle sessions                   h) help (every command)"
        echo "                                           q) quit"
        read -rp "> " c || return
        case $c in
            1) pulx; return ;;
            2) read -rp "Item number: " id; [[ -n $id ]] || continue
               wt=$(bash "$PULX_WINDOW" wt "$id")
               read -rp "Worktree name [$wt]: " w; w=${w:-$wt}
               read -rp "Effort (low/medium/high) [default from the list]: " eff
               echo "This makes ${PULX_ROOT:-/cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting}_$w from main (or reuses it), opens window $id and starts Claude."
               read -rp "Go ahead? [y/N] " c; [[ $c == [yY] ]] && pulx new "$id" "$w" $eff ;;
            3) read -rp "Item to reopen: " id; [[ -n $id ]] && pulx reopen "$id" ;;
            4) read -rp "Items to close (space-separated): " ids
               for id in $ids; do pulx close "$id"; done ;;
            5) pulx list ;;
            6) pulx asks ;;
            7) read -rp "Window: " id; [[ -n $id ]] && pulx kick "$id" ;;
            h|H) _pulx_help ;;
            q|Q|"") return ;;
            *) echo "Pick 1-7, h or q." ;;
        esac
    done
}
alias pm='pulx menu'
# -----------------------------------------------------------------------------------------------
