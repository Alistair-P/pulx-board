# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 15, report seq 66 (running), 17:50
- Step 2 rmkval 12539758 submitted on Alistair's yes and running (cap 16 core-h); files 174,403 (corrects 174,310).
- held: running (15.1)
- read in full: no

### 37, report seq 9 (needs-you), 17:50
- Confirms every Z3 candidate is judged on the wrong octave's threshold row (0/160, 0/159); est. ~4.5x Z3 FA per octave.
- Outside the seal; asks a fix before v1 runs: (a) threshold by own sweep top, or (b) recalibrate z3 rows.
- for overseer: NEEDS YOU fix choice, no plan step
- read in full: yes

### 52, report seq 18 (running), 17:50
- Pilot done (~5.2 core-h); route (B) pre-registered and submitted: m5B1 12539759, m5B2 12539760 (~265-300 core-h).
- for overseer: no plan step; #52 g5areal terminal line looks done
- read in full: yes

### 56, report seq 4 (running), 17:50
- Rescue R2/R4 job 12539757 submitted on Alistair's yes (cap 24, ~10 core-h).
- for overseer: no plan step
- read in full: no

### 38, report seq 11 (needs-you), 18:59
- Open keys 17-40 ks: none beyond margin; (c) not needed before tag. Z3 row fix (a) on z3row ffafbd1, tests pass, golden bit-identical, NOT queued.
- for overseer: NEEDS ALISTAIR yes/no to fix (a) and its scale/usable rule; no plan step
- read in full: yes
