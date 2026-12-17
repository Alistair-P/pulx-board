seq: 88
state: running
date: 2026-12-17T10:26Z
host: login7c
---
#15 intake: seq 63 / dl69 prep round 1 of 5 RUNNING (Alistair's yes, 17 Dec)

Job 12577968, array 1-15%4, batch 4 = first 15 of the 69 newly downloaded complete ODFs
  dir:  wt_intake15 at 7b83b7e (clean)
  cmd:  sbatch --array=1-15%4 slurm/submit_intake_prep.sh 4 stats/intake15/seq63_scope/dl69_batch4.txt stats/intake15/seq63_scope/plan_dl69.csv
  res:  1 CPU, 6000M, 2 h, cosma5 per task; 4 at once; expect 2-5 core-h (cap 30)
  out:  logs/intake15/slurm/prep_12577968_<task>.out/.err; results stats/intake15/batch4_slurm/
  stop: scancel 12577968
  Tasks 1-4 running on m5002, 5-15 pending (array limit).

Plan: stats/intake15/seq63_scope/plan_dl69.csv, rounds of 15 (batches 4-8: 15,15,15,15,9).
  Rounds sized for quota: each unpacked folder peaks ~160 files; run_batch refuses a task
  if count + 1000 > 194,000. After each round: quota_pack.py intake pack + delete
  (~160 -> ~40 files per folder), then next round's sbatch on a new yes.

Download leftovers: re-download of the 2 incomplete ODFs gave byte-identical files
  (the archive's own tarballs lack them). 0110930101 stays out (1 pn file missing).
  0109980101 lacks only MOS1 files: renamed ODF_tarballs/0109980101.tar.incomplete ->
  0109980101.tar on Alistair's yes, for a pn-only prep in a later round.

Files: 190057
State: running. Next report when 12577968 ends.
