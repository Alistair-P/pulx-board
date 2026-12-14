# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 15, report seq 77 (needs-you), 17:10
- Step C PASS: job 12556919, 0.06 core-h; 57 tars of 429 files (11.85 GB) re-read and hash-checked; nothing deleted. sha256 of 741 install sources recorded.
- Step D (submit_rmkD.sh, cap 8, expected 2-3 core-h) prepared, waits for Alistair's yes in its terminal.
- for overseer: NEEDS YOU (terminal ask), no plan step
- read in full: yes

### 52, report seq 25 (needs-you), 15:51
- Freeze acknowledged; nothing submitted; re-test script marked FROZEN. Login-only R1 validation figure possible.
- for overseer: NEEDS YOU unchanged (R1 for SW; FF/LW default), no plan step
- read in full: yes

### merge, report seq 30 (idle), 15:50
- Freeze acknowledged, idle; trial-rmk 5809b05, main f758bf9; waits for #15's F report and the go for G.
- for overseer: acknowledgement, no plan step
- read in full: no
