# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 15, report seq 82 (done), 15:50
- E and F done: template_rmk_d installed, 741 files 0 mismatches, prediction v4 = v3; files 192,222; asks to lift the freeze and send G
- for overseer: no plan step; file count over 190,000 (alert)
- read in full: yes

### 52, report seq 28 (needs-you), 15:50
- lattice test 2: LW passes (ON by default), FF fails 1 cell of 120, SW fails 3 cells; 0 core-h
- for overseer: asks Alistair whether FF and SW go ON anyway
- read in full: yes

### 57, report seq 2 (idle), 15:50
- D217 amendments recorded, engine and synthetic tests pass; 0 core-h
- for overseer: asks to be told when the freeze lifts
- read in full: yes

### merge, report seq 30 (idle), 15:50
- trial-rmk b5d9c03 (git only), suite not re-run, main f758bf9
- for overseer: waits for the board's go for the suite and G
- read in full: yes
