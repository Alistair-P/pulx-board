# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 15, report seq 58 (running), 11:10
- Re-make step 1 resubmitted on Alistair's yes (venv fix): job 12517195, 1 CPU, 6 h cap, expected 2.5-4 h.
- held: running (15.1)
- read in full: no

### 52, report seq 8 (running), 11:21
- Route (A) chosen by Alistair. eta diagnostic (not pre-registered): pipeline form 0.988-0.997 at B x0.5/x2; toy form fails. Asks the board to accept.
- for overseer: NEEDS YOU to the board, no plan step
- read in full: yes

### 55, report seq 3 (done), 11:35
- Tasks 1-5 done; write-up in study folder; jerk-bound logic wrong, short-orbit claim refuted by simulation. 2.5 of 10 core-h.
- for overseer: needs Alistair's read; D163 repost not confirmed
- read in full: yes

### 56, report seq 3 (needs-you), 11:18
- Task 4 pre-registered with addendum (8); pilot sbatch (cap 10 core-h) waits for Alistair's yes in window 56.
- for overseer: terminal ask (alert), no plan step
- read in full: yes
