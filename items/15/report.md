seq: 88
state: running
date: 2026-12-17T11:24Z
host: login7c
---
#15 intake: dl69 prep round 2 of 5 RUNNING (Alistair's yes, 17 Dec)

Job 12578441, array 1-15%4, batch 5 = ObsIDs 16-30 of the 69 complete new ODFs
  dir:  wt_intake15 at 7b83b7e (clean)
  cmd:  sbatch --array=1-15%4 slurm/submit_intake_prep.sh 5 stats/intake15/seq63_scope/dl69_batch5.txt stats/intake15/seq63_scope/plan_dl69.csv
  res:  1 CPU, 6000M, 2 h, cosma5 per task; 4 at once; ~2 core-h expected
  out:  logs/intake15/slurm/prep_12578441_<task>.out/.err; results stats/intake15/batch5_slurm/
  stop: scancel 12578441
After it ends: check 15 rows, intake pack + delete the 15 folders, report, round 3 on a new yes.
Quota no longer limiting (9 obs packed + 10 merged worktrees retired, report 20261217b).

Files: 174098
State: running.
