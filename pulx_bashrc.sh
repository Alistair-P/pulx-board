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
#   pulx --check  show what a restore would open, and open nothing.
# Edit PULX_SKIP and PULX_PICK below as items finish or conversations change.
PULX_RESTORE=${PULX_RESTORE:-$HOME/restore_sessions.py}
PULX_SKIP="8 12 25 31 36 39 40 45"        # finished items (45 is #42's conversation)
PULX_PICK="merge=eadb4f1b 42=615b52a3"    # conversations the script can't place by itself
PULX_ASKS=${PULX_ASKS:-$HOME/pulx-board/pulx_asks.sh}

_pulx_node() {   # prints "here" if the session is on this node, else the node that has it, else nothing
    local sess=pulx node
    if tmux has-session -t "$sess" 2>/dev/null; then echo here; return; fi
    node=$(cat "$HOME/.pulx_node" 2>/dev/null)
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
        echo "$here" > "$HOME/.pulx_node"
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
    echo "$here" > "$HOME/.pulx_node"
    if [[ -n ${TMUX:-} ]]; then tmux switch-client -t "$sess"; else tmux attach -t "$sess"; fi
}
# -----------------------------------------------------------------------------------------------
