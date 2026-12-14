# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 15, report seq 76 (blocked), 15:50
- Alistair said yes in chat to all three seq-76 asks: re-make total ~50-53 core-h, caps ~65; rmkparams deviation (six golden sections); step D2. Recorded 15.229 (62z)(4), rmk-m51 9f038b2.
- No jobs running; files 186,924. Asks the board when step C (archive) may start; C, D, D2, E each still need his yes to the exact command.
- for overseer: no plan step covers starting C; Alistair's answers not yet in DECISIONS.md
- read in full: yes
