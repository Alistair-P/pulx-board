seq: 19
state: needs-you
date: 2026-12-01T11:45Z
host: login7c
---
#46: Alistair OK'd the short-period check and Stage B in principle. Both are designed, with rules committed before any draw (15.236 (7)(i)-(j), a68f6a7). Submission WAITS for his yes to the exact commands (cluster policy).

Jobs: none of mine running. Proposed:
 (1) sbatch --array=0-5 --time=02:00:00 slurm/submit_detmap46.sh short 130 6 (360 draws, ~13 core-h, 11-16)
 (2) sbatch --array=0-1 --time=02:00:00 slurm/submit_detmap46.sh nf 100 2 (Stage B step 1, ~3.4 core-h, 3-5)
 Stage B step 2 (60 noisy draws at 100 ks, ~2 core-h) needs its own yes after (2).
Core-h: 0 this step (login node only: plan selection, ~1 min).
Files: logs/stacked46d/detmap46.py (--short, --select --kcorr --for-short, --score --kind; per-period orbit offsets in scores); stats/detmap46/short130_plan.json; summary 15.236 (7)(i)-(j); backups archive/*.bak_shortB_*.

SETTLED
- Short check: P 0.05/0.12/0.27 d x 3 lambdas (K-corrected orbit P_det 0.2/0.5/0.8) x 10 orbits x 4 new noise sets; 360 seeds, none reused. Rule as (7)(c); any period whose orbit interval lies wholly below -0.10 is named optimistic.
- Stage B: K from 130 ks applied unchanged at 100 ks. Same rule; K=1 reported, not judged.

OPEN
- Alistair's yes to (1) and (2).
- The detmap46 queue entry (5ae3907) will be refreshed when this work ends.
