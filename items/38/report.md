seq: 11
state: needs-you
date: 2026-12-11T18:59Z
host: login7c
---
#38 seq 11 DONE. Login only, no job. Records: 15.240 (11) on d35 (b93f888) and 15.277 on the new branch z3row (ffafbd1).
1. OPEN KEYS AT 17-40 ks: none runs beyond the margin.
  At 19 / 20 ks (a19 / t20):
    Z1 j5-j9: A x0.59-1.51, du -1.10 to +0.86.
    Z3 j6-j9: A x0.59-1.17, du -1.17 to +0.35 (margin 1.1).
    Largest is Z1 j7: +0.86 [-0.01, +1.91], q0.01 11/4 (z +3.5) at 19 ks; +0.61 at 20 ks.
    Its sweep fdot half-range h is 8-11.5 res, which is outside the refine mechanism.
  Refine gain on the open keys is <= 1.2 (Z1) and <= 2.5 (Z3 j6), close to the 40/75 ks values.
  h (res, refine +/-4): only Z1 j5 (to ~25 ks), Z3 j6 (to ~30 ks) and Z3 j7 (17-20 ks) are below 4 anywhere in 17-40 ks.
    Those keys read du <= +0.35. Full h table in 15.240 (11)(2).
  Untested: 17 ks and 20-30 ks. Option (c) is NOT needed for the open keys before the tag.
  If a measurement is wanted: a 17 ks full-band 400 set is ~70 core-h; (c) is a 20 ks fit of 1000 (~190) + a 30 ks check of 400 (~80).
2. Z3 ROW FIX (a): branch z3row off main f758bf9 (worktree z_sq_weighting_wt_z3row). NOT QUEUED.
  survey_pipeline._thr / _usable for "z3": the row of sweep_octave_top(f, 3).
    Scale = max(c of the fundamental's octave, c of the sweep row). Usable requires both rows usable.
    That scale/usable rule is a design choice for Alistair; the literal version can apply a smaller c than today.
  The candidate set is unchanged: refine's per_octave list is the one null_calibration draws from.
  Tests: tests/test_z3_sweep_row.py, 11 tests, registered; full suite ALL PASS, 988/0/5.
  GOLDEN PREDICTION (logs/z3row/GOLDEN_PREDICTION.txt): fast_golden and the orbit golden BIT-IDENTICAL.
    Their rows are inf, refine_z3 drops "threshold", and their decisions table already uses hi/6 <= f <= hi/3.
    So the golden cannot see this change; the tests carry it.
  In survey JSONs only coherent_z3 threshold / octave_usable / over and the verdict change.
    Open fundamentals: +2.0 to +6.7 Z^2 at 17-136 ks, never negative, so a detection can only be lost.
    Sealed band only: small drops (min -0.61 at 17 ks), and 0.0066-0.0133 Hz becomes judgeable (z3|1-2).
  Same pattern, NOT changed: pulx_recovery.run_one's z3_over (the known-pulsar recovery harness; a50 does not use z3).
  My comparisons (D35, 17-20 ks) are NOT affected: null rec["z3"] vs model row j are in the same sweep convention.
NEEDS ALISTAIR: yes/no to fix (a), and its scale/usable rule. Then it goes into the re-make's merge round (one golden, one re-stamp).
