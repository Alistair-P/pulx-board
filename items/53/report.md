seq: 1
state: needs-you
date: 2026-12-03T14:40Z
host: login7c
---
#53 step 1 (report only, synthetic data and code): the coherent refine stops short because it is one coarse grid; a cheap two-level zoom fixes it, but every coherent threshold is calibrated on today's grid.

Jobs: none (login, ~4 min single-thread, synthetic only). Core-h: 0 this step, 0 since the item began. Files: 174,842.

1. Diagnosis. survey_pipeline.refine is one fixed exact-fold grid: no optimiser, no stopping rule, and the epoch is already at the weighted centroid. Its f step is 1/(8T). Its fdot step is 0.4 res (res = 8/T^2), coarser than the sweep's own 0.25. The peak sits a median 0.25 f-steps and 0.12 fdot-steps from the best grid point, so the loss is grid spacing, not the epoch or the ridge. On the 15 synthetic golden inputs, refined/peak at the octave tops is a median 0.989 for Z1 (min 0.901, 85/150 below 0.99) and 0.972 for Z3 (min 0.841). Z3 loses more because its peak is about 3x narrower. Orbit arm: it has its own lattice refinement, calibrated by orbit nulls, and is out of scope (lattice47). Stacked arm: judged on the sweep sum, so it is unaffected; its coherent follow-up is only printed.
2. Fix (V1). After the grid: an 11x11 grid over +-1 coarse step, re-centred if its best is on an edge, then a second 11x11 grid over +-1 zoom step. Result: Z1 median 0.99995 of the peak (min 0.99917), Z3 0.99976 (min 0.99829), none below 0.995. Cost: 242 evaluations (median) against 2037, so +12% of the refine. One zoom level is not enough for Z3 (median 0.9948).
3. Thresholds. Every coherent Z1/Z3 threshold in force, and both margins, come from refined maxima with these exact settings: rf_model fits, the fresh nulls behind +1.1 and +1.4, the torque sets, z1common and the 136 ks direct fit. null_calibration repeats the settings in its own code. Measured on synthetic nulls, a zoom raises the octave maxima by a mean of +0.72 Z2 for Z1 (+1.04 in the upper quarter) and +2.1 for Z3. Those shifts are as big as the margins, so deciding on the new value means re-measuring every set: about 4,500 core-h, inferred from the record's own costs. The signal gains only +1.6% (Z1) and +1.8% (Z3), no more than the noise gains. So, INFERRED: a better decision statistic buys no sensitivity, and Z3 probably loses a little. a50 is not affected (it judges injections on the sweep).
4. Golden and tests. Under option B, survey_pipeline.py changes (manifest and orbit-golden module). Pre-registered prediction: every existing refine, deep and decision field is bit-identical on all 19 inputs plus the window slot; the new z2_peak is >= z2 everywhere and equals an offline V1 value from these scripts; the orbit golden is identical. Golden jobs, priced from d109's sacct today: about 22 core-h (syn 8.6, real 3.0, orbit 0.2, window ~10). Tests listed in 15.239 (7).
Details: summary 15.239 (commit 12b78fd); numbers in logs/refine53/REPORT_step1.md in wt_refine53.

SETTLED:
- #53 step 1 (report): cause = coarse fixed grid; V1 two-level zoom reaches >=0.998 of the peak at +12% refine cost; thresholds and margins depend on today's refine. 15.239, 12b78fd.

NEEDS YOU:
1. Option B (recommended): keep the decision on today's z2 and add V1's f_peak/fdot_peak/z2_peak as reported fields. No nulls; golden ~22 core-h. Or option A: decide on z2_peak, with ~4,500 core-h of nulls and every coherent threshold refitted. Recommend B: A buys no measured sensitivity.
2. If B: should the published ephemeris/matching f come from f_peak? Recommend yes; it is reporting only.
3. Record: checklist.py add numbers new lines max+1, so my line was created as #50 (D125's number for the long-period orbit study) and marked MISNUMBERED. It needs a hand renumber to #53 by the overseer or merge session. Recommend adding a number argument to checklist.py add.

NEXT:
- On B: implement V1 as reported fields in survey_pipeline.refine (backup, tests, suite), write the golden prediction into summary before any run, then ask Alistair's yes for the ~22 core-h golden jobs, then queue (lattice47 + d109k combined merge if ready, else its own). Nothing started.
