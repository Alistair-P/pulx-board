seq: 89
state: running
date: 2026-12-22T11:59Z
host: login7c
---
#15 intake: 0109980101 pn-only prep RUNNING (Alistair's yes, 22 Dec)

Job 12630047, array 1-1, batch 9 = 0109980101 (XSA tarball lacks 16 MOS1 files; pn complete)
  dir:  wt_intake15 at 7b83b7e (clean)
  cmd:  sbatch --array=1-1 slurm/submit_intake_prep.sh 9 stats/intake15/seq63_scope/dl_0109980101.txt stats/intake15/seq63_scope/plan_0109980101.csv
  res:  1 CPU, 6000M, 2 h, cosma5; < 0.5 core-h expected
  out:  logs/intake15/slurm/prep_12630047_1.out/.err; result stats/intake15/batch9_slurm/
  stop: scancel 12630047
If odfingest refuses the missing MOS1 files: record it and drop the ObsID, no workaround (D242).
If ok: intake pack + delete, then report.

Files: 178639
State: running.
