seq: 88
state: running
date: 2026-12-20T14:15Z
host: login7c
---
#15 intake: dl69 prep round 3 of 5 RUNNING (Alistair's yes, 20 Dec)

Job 12608897, array 1-15%4, batch 6 = ObsIDs 31-45 of the 69 complete new ODFs
  dir:  wt_intake15 at 7b83b7e (clean); dry-run: 15/15 prep, tarballs present
  cmd:  sbatch --array=1-15%4 slurm/submit_intake_prep.sh 6 stats/intake15/seq63_scope/dl69_batch6.txt stats/intake15/seq63_scope/plan_dl69.csv
  res:  1 CPU, 6000M, 2 h, cosma5 per task; 4 at once; ~2 core-h expected
  out:  logs/intake15/slurm/prep_12608897_<task>.out/.err; results stats/intake15/batch6_slurm/
  stop: scancel 12608897
Done so far: 30/69 prepped and packed (rounds 1-2).
After it ends: check 15 rows, intake pack + delete, report, round 4 on a new yes.

Files: 176556
State: running.
