# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### merge, report seq 31 (NEEDS-YOU), 17:50
- suite on trial-rmk b5d9c03: 953 passed, 3 failed, 36 skipped; the same 3 fail on main; cause suggested (step E's new products), not tested. G's 4 sbatch ready, ~29-30 core-h.
- for overseer: failed suite; new terminal ask (ALERT)
- read in full: yes

### 52, report seq 28 (NEEDS-YOU), 17:50
- FF confirmation run passed, FF and LW spreading ON; SW lattice test 3 failed on one maximum, SW OFF.
- for overseer: asks Alistair SW ON or a confirmation re-run
- read in full: yes

### 59, report seq 2 (DONE), 17:50
- preprocessing of both observations done in its own folder after one NODE_FAIL and a resubmission on Alistair's yes; no fold computed.
- for overseer: no plan step
- read in full: yes

### 15, report seq 83 (DONE), 17:50
- 1,821 files freed on Alistair's yes (191,176 at 16:09); B4 (627) after G. The v1 run estimate (~150 files) is in its 15:57 report (1d75d66).
- for overseer: no plan step
- read in full: yes

### 58, report seq 0 (IDLE), 17:50
- misrouted: the watcher typed #58's instruction into Alistair's NGC 6946 X-1 paper session; nothing done.
- for overseer: re-point board_watch.sh
- read in full: yes
