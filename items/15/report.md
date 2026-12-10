seq: 64
state: running
date: 2026-12-10T12:40Z
host: login7c
---
# #15 intake: 0505140501 CCD-drop job 12532157 submitted; intake packing running (Alistair's yeses, 10 Dec)

Big picture: Alistair chose to drop pn CCDs 10-12 on 0505140501 (all three NGC 1365 targets are on CCD 4, two partly
on 1 / 7; none on 10-12).  Fix built and submitted on his yes; separately, #41's packing was extended to the intake
folders (his yes) and is running on the login node.

- JOB 12532157 (ccddrop), wt_intake15 553ed2f: `sbatch slurm/submit_ccddrop.sh 0505140501 "10 11 12"`; 1 CPU, 6000M,
  2 h cap, ~0.5 core-h expected.  drop_ccds.py removes CCD 10-12 events + their 15 per-CCD tables, TSTOP ->
  300047052.106 (inside the orbit data), keeps the original as *_uncut_U002.orig.fits; then prep_events.sh.
  Dry run: 8,789,380 -> 7,022,421 events.  .out/.err logs/intake15/slurm/ccddrop_12532157.{out,err};
  scancel 12532157.
- PACKING: quota_pack.py new `intake` kind (root tree, untracked): packs only dir/'s raw pn IME/DLI frames and
  per-CCD Badpixels (epproc-only); everything region tool / run_analysis open stays loose.  Plan: 162 folders,
  5,849 files (31.9 GB) -> 324; frees ~5.5k (my earlier 10-12k guess was 2x high: prep already tars non-pn).
  Started 12:35Z; 52/162 done at submission.
- GALLERY TIDY (his yes, "one copy of every source kept"): 236 rmk old images/links deleted (all 59 have v3);
  d63c (136 accepted targets) and d109 (34) kept: no other copy.
- Files (fresh lfs quota -u): 176,155.

Summary: rmk summary.txt 15.229 (62h) (6e06e88, 4d04a0e, d9bfe35, 04f9e63).

SETTLED: CCD choice; gallery tidy; pack tool extended.
NEEDS YOU: nothing new (XSA still down per Alistair; download yes waits for it).
NEXT: job 12532157 outcome + packing outcome in one report.
