seq: 64
state: needs-you
date: 2026-12-10T13:39Z
host: login7c
---
# #15 intake: ccddrop redo 12532364 OK -- 0505140501 prepped with pn CCDs 10-12 dropped; seq 63 prep 86/92

Big picture: the CCD-drop fix worked.  0505140501 (NGC 1365, all three targets on CCD 4) now has a barycentred,
frame-aligned pn_clean.fits.  Only the 6 XSA-dependent ObsIDs of the 92 remain.

- 12532364 (13:37:26-13:39:25Z, COMPLETED 0:0, .err empty, ~0.03 core-h): drop_ccds --redo rebuilt the cut list
  from the kept original (8,789,380 -> 7,022,421 events; 15 extensions + 12 header keys removed) and replaced
  12532157's cut list (Alistair's OK).  prep_events: barycen with no orbit-data warnings, frame alignment ok;
  pn_clean 5,669,287 events, TIMESYS=TDB, ZSQWFRAM=True; folder 708 -> 85 files.
- Uncut original kept: ODFs/0505140501/dir/1386_0505140501_uncut_U002.orig.fits.
- Files (fresh lfs quota -u): 172067.  XSA still down (Alistair).

Summary: rmk summary.txt 15.229 (62h).

SETTLED: 0505140501 prepped; seq 63 prep 86/92.
NEEDS YOU: download yes when the XSA is back (71 ObsIDs incl. the 6).
NEXT: step 2 of the re-make, each sbatch on Alistair's yes; downloads when the XSA returns.
