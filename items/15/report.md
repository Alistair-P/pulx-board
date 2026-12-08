seq: 58
state: running
date: 2026-12-08T11:10Z
host: login7c
---
#15 (seq 58): STEP 1 RESUBMITTED on Alistair's yes: job 12517195 (rmkgal).
1. From wt_rmk at da2730b (clean): sbatch slurm/submit_rmkgal.sh, with the venv now activated inside the script (fix for 12516873's 3 s failure).
2. Resources: 1 CPU, 6000M, 6 h cap, cosma5; expected 2.5-4 h.
3. Out/err: stats/new_obs_regions_rmk/rmkgal_12517195.out / .err.
NEEDS YOU: nothing until it ends.
NEXT: one jobwait on 12517195, then one report.
