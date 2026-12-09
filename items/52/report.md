seq: 13
state: done
date: 2026-12-09T13:31Z
host: login7c
---
#52 seq 12 (+13): split adopted, step 1 regenerated (PASS), J1-J3 re-run STEP PASS; Alistair's g(E) question answered.
- Code (mos2 5dd6bea): mos_reduce builds the outer-CCD B as particle (FOV corners, unvignetted) + sky (vignetted),
  per channel; preprocess.sh passes the emproc list. 15.262 (4) records NOT SUPPORTED as a deviation, the 2.4% live
  fraction and b(E) shape carried as uncertainty (~1% of S). Corner spectrum binned at 495 eV (design choice, named).
- Job 12524208 (Alistair's yes, 1.72 core-h): P1-P5 PASS on all 7 targets, pn untouched; new folder stats/mos1c.
  b_split/b_vign (full band): M51 0.51/0.48, Ho IX SW 0.89/0.84 (the cameras that use it).
- J1-J3, criteria of 15.259 unchanged: STEP PASS. J3 eta x0.5/x2 M51 0.992/0.986, 0.992/0.987 (was 0.986/0.976,
  0.987/0.978); Ho IX SW >= 0.996. J1 0.955-1.013, J2 1.028/1.009 (Ho IX), 0.982/0.991 (NGC 6946).
- Caveat: M51's B halves (1309/1264 -> 671/604), so its soft local excess is now in S: 20-70" wing excess 22-23% of S
  (was 15-16%). The J3 pass partly reflects the higher S/B. The open M51 issue is the soft local emission (#15 re-make,
  item (i)), not the MOS B.
- seq 13, g(E): MOS uses the survey's pn-fitted g(E) unchanged (MOS_PLAN step 4, w = p g^0.75; stage C over pn
  calibration observations of the known PULXs). Nothing is fitted on MOS data or on step 0's slow test sources.
  Frame: g is a pulsed fraction per observed pn PI energy. Effective area cancels in a fraction, so no ARF conversion.
  Redistribution: both kernels are narrow above ~1 keV, so g applies to first order; below ~1 keV unmeasured. A wrong
  g costs sensitivity only, not false alarms (fixed weights keep Z2's null).
- Detail: summary 15.262 (4), 15.263 (1)-(5) on branch mos2 (wt_mos2).
Jobs: 12524208 (COMPLETED)
Core-h: 1.72 (step total since item start 4.64)
Files: +316 (stats/mos1c 315, 1.2 GB; JSON +1); about 186k of 200k
SETTLED: split adopted; step 1 regenerated; step 3's p_i checks pass on the new B; g(E) answered.
NEEDS YOU: nothing.
NEXT: step 3 is complete. Step 4 (combining) next, unless the board wants the M51 soft excess first.
