seq: 88
state: running
date: 2026-12-20T15:16Z
host: login7c
---
#15 intake: dl69 prep round 4 of 5 RUNNING (Alistair's yes, 20 Dec)

Job 12608977, array 1-15%4, batch 7 = ObsIDs 46-60 of the 69 complete new ODFs
  dir:  wt_intake15 at 7b83b7e (clean); dry-run: 15/15 prep, tarballs present
  cmd:  sbatch --array=1-15%4 slurm/submit_intake_prep.sh 7 stats/intake15/seq63_scope/dl69_batch7.txt stats/intake15/seq63_scope/plan_dl69.csv
  res:  1 CPU, 6000M, 2 h, cosma5 per task; 4 at once; ~2 core-h expected
  out:  logs/intake15/slurm/prep_12608977_<task>.out/.err; results stats/intake15/batch7_slurm/
  stop: scancel 12608977
Done so far: 45/69 prepped and packed (rounds 1-3).
After it ends: check 15 rows, intake pack + delete, report, round 5 on a new yes.

Files: 175940
State: running.
