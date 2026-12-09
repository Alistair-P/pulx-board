# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 15, report seq 62 (needs-you), 11:47
- D172 implemented on rmk (5def384): P13's NW source fitted as the only neighbour in 0804670201/0301/0401/0501/0601; test_d63 45/0/0; step 2 still in the 9-14 core-h estimate; (62f).
- for overseer: NEEDS YOU to Alistair (gallery v3 verdicts; optional redraw of 5 P13 PNGs); no plan step answers it
- read in full: yes
