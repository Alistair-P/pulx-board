# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->
### 44, report seq 36 (done), 11:46
- Closing D165 (#57) per D184: (1),(2) not pursued; phys165 queued for merge at 27b4c2e (summary 15.270-15.274, scripts, one PF_OUTDIR line in detmap46.py). 25.3/50 core-h. No jobs.
- Deviation: stats not in git (.gitignore /logs/** rule); untracked copies in logs/phys165/results/; force-add is Alistair's call. rm of 4 leftovers shown in its terminal, waiting for his yes.
- held: for overseer (no plan step for seq 36; new terminal ask; deviation)
- read in full: yes
