# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 15, report seq 84 (needs-you), 19:50
- 3 red suite tests diagnosed and fixed on rmktests 6099185; suite on trial-rmk + rmktests 1,002/0/37. The check on the
  pre-switch products is not run: it needs Alistair's yes (extract, run, delete). Files 195,231.
- for overseer: no plan step; T2 comb gate now takes count 2K; new terminal ask; files over the alert line
- read in full: yes

### 57, report seq 5 (needs-you), 19:50
- N_H joint fits done; calibrators P13 and NGC 5907 only; task 3 not distinguished (no power).
- for overseer: three questions (pause task 4, M82 X-2 reported separately, NGC 300 at its floor); no plan step
- read in full: yes
