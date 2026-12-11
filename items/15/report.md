seq: 66
state: running
date: 2026-12-11T16:32Z
host: login7c
---
#15, board seq 66: STEP 2 SUBMITTED on Alistair's yes (11 Dec): job 12539758 (rmkval) is RUNNING on m5004.

- It was submitted from wt_rmk at f2f1419, with the tree clean.
- Command: sbatch slurm/submit_rmkval.sh. Resources: 2 CPUs, 12000M, 8 h, cap 16 core-h, expected 10-15.
- Order: restore the 890 files (52 packed observations, each hash-checked, with a manifest), then preprocess -a on the
  57 + 57 tagged sections, then run-set, then collect (D103 rules plus the D189 interval rule).
- Output goes to stats/rmk_validation/ (rmkval_12539758.out / .err). To stop it: scancel 12539758.
- One background jobwait is running.
- Correction to report 20261211a: its Files line, 174,310, was written by hand. Fresh count now: 174,403.

SETTLED: step 2 running.
NEEDS YOU: nothing until it ends.
NEXT: report at the job's end (results to 15.229 (62k)). Waiting on the XSA download.
