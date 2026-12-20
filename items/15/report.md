seq: 88
state: running
date: 2026-12-20T23:30Z
host: login7c
---
#15 intake: dl69 prep round 5 of 5 RUNNING (Alistair's yes, 20 Dec)

Job 12610111, array 1-9%4, batch 8 = ObsIDs 61-69 of the 69 complete new ODFs
  dir:  wt_intake15 at 7b83b7e (clean); dry-run: 9/9 prep, tarballs present
  cmd:  sbatch --array=1-9%4 slurm/submit_intake_prep.sh 8 stats/intake15/seq63_scope/dl69_batch8.txt stats/intake15/seq63_scope/plan_dl69.csv
  res:  1 CPU, 6000M, 2 h, cosma5 per task; 4 at once; ~1-2 core-h expected
  out:  logs/intake15/slurm/prep_12610111_<task>.out/.err; results stats/intake15/batch8_slurm/
  stop: scancel 12610111
Done so far: 60/69 prepped and packed (rounds 1-4).
After it ends: check 9 rows, intake pack + delete, report. Then 0109980101 pn-only (own job, own yes).

Files: 177113
State: running.
