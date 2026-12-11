seq: 9
state: needs-you
date: 2026-12-11T15:59Z
host: login7c
---
#37 board seq 9 (D190): how v1_collect's seal treats Z1 j3-j4 and Z3 j3-j5. Login only, from the code; no job, no survey output.
Jobs: none. Core-h: 0. Files: 174399 of 200,000 (lfs quota, now).
1. YES. A Z3 candidate's f_sweep, f and f_peak are all the FUNDAMENTAL (the sweep's f_grid_n; refine folds nharm=3 about it).
   Z3 has no deep list; the stacked arm is Z1 only. j3-j5 fundamentals are 0.0177-0.142 Hz, refinement moves f <= 6.5 cells,
   the seal drops f <= seal + 10/T with seal >= 0.2125 Hz everywhere: every Z3 j3-j5 candidate is dropped, 73/73.
   Every Z1 j3-j4 candidate too (refined, follow-up, deep, stacked, orbit: each by its own f <= 0.2125 Hz).
2. YES, rows go by label (top hi <= seal). Rows j3, j4 are dropped everywhere. Row j5 (0.2125-0.425) survives for the 58 targets
   sealed at 0.2125 (dropped for 4 + 11) while all its own-sweep Z3 candidates are dropped. The CSV writes no threshold rows,
   only the verdict's threshold.
3. NO candidate of those keys reaches the open output by any route (verdict from surviving refined lists only; red_c blank;
   f_min_red and sensitivity rows from open octaves).
   BUT j5's Z3 THRESHOLD does, through a label mismatch outside the seal: survey_pipeline groups Z3 candidates and picks
   their threshold by the octave CONTAINING THE FUNDAMENTAL, while row j's z3 is calibrated (null_calibration) for the sweep
   whose fundamentals are [hi_j/6, hi_j/3]. An open Z3 candidate at 0.2125-0.425 Hz comes from the 0.85 / 1.7 Hz sweep but is
   judged on row j5: at 19.5 ks 54.4 vs its own sweep's 57.2 / 59.9; at 60 ks 60.8 vs 63.2 / 66.4. Every open Z3 candidate is
   judged 2.4-5.6 in Z^2 BELOW its own sweep's threshold (anti-conservative). Code reading only, not checked on nulls.
   Also by design: an open Z1 candidate can be the 2nd / 3rd harmonic of a sealed fundamental; the seal tests own f only.
SETTLED: 1-3 above; recorded 15.265 (11), fullrun37 a19139d (main f758bf9 + 1), queued, golden not needed.
NEEDS YOU: the Z3 label mismatch (pre-existing, certified modules, not #37's). Recommend: #38 confirms it with one null
   realisation (compare the octave each Z3 candidate is judged in with the one its null max was recorded in) before D190 is settled.
NEXT: nothing running; waiting for the next instruction.
