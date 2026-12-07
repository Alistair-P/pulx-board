# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 52, report seq 5 (needs-you), 19:44
- MOS step-1 test 12514430 completed (0.77 core-h); P1-P4 pass, P5 FAILS on the two Small Window obs (background area 0).
- Corrects its own claim: scoping did mark M51 ULX-7 in the window; asks fix choice (rec. (a)) and keep/reverse of the widening (rec. keep).
- for overseer: NEEDS YOU not covered by a plan
- read in full: yes

### 55, report seq 2 (needs-you), 19:45
- Task 2 done: residual rms 1/57.1 of naive; Z2_1 loss at paper's jerk 2.8%; paper's jerk bound is not a bound below ~0.9 P_UL; "will preclude" -> "will not preclude".
- Task 1 waits for Alistair's set-up values in #55's terminal.
- for overseer: NEEDS YOU not covered by a plan
- read in full: yes
