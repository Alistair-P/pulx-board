seq: 64
state: running
date: 2026-12-10T13:37Z
host: login7c
---
# #15 intake: ccddrop REDO job 12532364 submitted (Alistair's yes + OK to replace the failed cut)

Big picture: 0505140501's CCD-drop rerun is running, with the fix for 12532157's failure (the dropped CCDs'
header pointers to their GTI tables now removed too).

- 12532364 (ccddrop), wt_intake15 2d69e6b: `sbatch slurm/submit_ccddrop.sh 0505140501 "10 11 12" redo`;
  1 CPU, 6000M, 2 h cap, ~0.5 core-h expected.  drop_ccds --redo rebuilds the cut list from the kept original
  (*_uncut_U002.orig.fits) and replaces 12532157's cut list (Alistair's OK), then prep_events.sh.
  .out/.err logs/intake15/slurm/ccddrop_12532364.{out,err}; prep log logs/intake15/ccddrop/0505140501.log;
  scancel 12532364.
- XSA still down (Alistair).  Files: 172,677 at the last report.

SETTLED: rerun submitted.
NEEDS YOU: nothing until it ends.
NEXT: its outcome.
