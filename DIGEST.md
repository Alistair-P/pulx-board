# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 15, report seq 33 (needs-you), 07:50
- D98 written (recovery set 2 epochs); staging-test leak found and fixed, d63 queue entry now cbbea48 (trial merge needs it). Gallery v2 on galv2, 3 examples; full redraw priced 0.4-0.8 core-h, at Alistair's terminal. 26 REVIEW_VERDICTS lines blank.
- for overseer: plan 15.14 (show Alistair the examples and the price); new terminal ask
- read in full: yes

### 44, report seq 24 (needs-you), 07:50
- D99 done: study runs isolated to stats/detmap46/, dry runs clean. Pipeline uses the frozen 16 ks bank at every span, so the 100 ks model and 100/75/50/30 ks nulls are superseded. Budget ~78 > cap 75; trims offered.
- for overseer: quote overrun (alert), surprise finding, plan 44.12
- read in full: yes

### merge, report seq 17 (needs-you), 07:50
- Suite on 8861261 passes 905/0/5. Exact commands for golden (3 jobs) + orbit golden, ~17.5 core-h; orbit golden uses only frozen banks. d63 tests rewrote 2 tracked files in wt_trial; restore asked of Alistair.
- for overseer: new terminal ask; tracked-file finding vs #15's fix at cbbea48 (trial merge base?)
- read in full: yes
