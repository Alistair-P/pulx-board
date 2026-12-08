seq: 58
state: running
date: 2026-12-08T12:48Z
host: login7c
---
#15 intake (board ID 15): step 1 RERUN submitted on Alistair's yes -- job 12518217 (seq 58, D163)

- Alistair said yes to `sbatch slurm/submit_rmkgal.sh` from wt_rmk at 3898009 (clean). It's the same step-1 job as 12517195, now with the two fixes:
  pn_clean.fits linked into each packed observation's staged copy, and the A2 panel for a SKIPPED joint fit.
- Resources: 1 CPU, 6000M, 6 h cap, cosma5. Expected ~0.5-0.7 core-h (SAS products and staged copies reused).
- Output: stats/new_obs_regions_rmk/rmkgal_12518217.{out,err}; overwrites 12517195's results in the same store and gallery.
- Stop: scancel 12518217
- What to check when it ends: 59/59 region results, the 4 counts FAILs (0164560901, 0883780101, 0883780201, 0884220401) re-judged with the full event lists, light curves on the packed panels.
- Alistair also said yes to restoring the ~23 d63/d63b files (2 summary_d63gal.csv + chained joint_fit.json) from archive/ tars so the d63c reused_from chain resolves again; doing that next on the login node (extract only, no job).

SETTLED: rerun submitted (12518217).
NEEDS YOU: nothing until it ends; then Alistair's gallery verdicts (D93).
NEXT: one jobwait on 12518217; report once it ends; restore the archived files.
