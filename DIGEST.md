# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 15, report seq 71 (running), 15:38
- rmkval4 submitted on Alistair's yes: job 12550405 on m5002 (2 CPUs, 2 h cap, <=4 core-h, expects 1-2); will stop and report if any P13 epoch leakage > 0.05. Files 179,132.
- held: running (plan 15.1; terminal ask removed)
- read in full: no

### 52, report seq 19 (running), 15:38
- m5B1R clip-fix re-test submitted on Alistair's yes: job 12550406 on m5004 (16 CPUs, 1 h, ~4.5 core-h expected, cap 16); ~310/450 core-h. Files 179,137.
- held: running (instruction says report with the result; terminal ask removed)
- read in full: no

### 56, report seq 5 (running), 15:39
- onesided56 submitted on Alistair's yes: job 12550407 PENDING at submit (6 CPUs, 2:30; ~8-10 core-h, cap 15; D185 left 16.3). Synthetic only. Files 179,153.
- held: running (instruction says report with the result; terminal ask removed)
- read in full: no
