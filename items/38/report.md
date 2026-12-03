seq: 4
state: needs-you
date: 2026-12-03T13:50Z
host: login7c
---
#38 (38.4, D35): plan and price for spans below 17 ks. Report only, nothing run. The nulls are ~50-150 core-h for the coherent arms, plus an orbit-arm choice that goes from ~0 to ~1,000 core-h.

Jobs: none
Core-h: 0
Files: none written except this report (not re-read: 154,866 on 26 Nov)

SETTLED:
- What v1.0 does below 17 ks (main 864930c). search_config gives "pre-floor" (FMIN 0.01 Hz, no torque floor, rf_model.json). Every coherent Z1/Z3 row is NaN (validated range 17-136 ks, and 0.01-0.053 Hz needs 20 ks), so no a50 and the target is OUT (15.229 (10)). The stacked arm never runs (M = ceil(T/30 ks) = 1). The long part needs at least 57.5 ks.
- New finding: the orbit arm is not refused below 16 ks. segment_edges gives M = 1, and measured_orbit_threshold(1, ...) returns M1's thresholds, measured on 16 ks spans. So a 10 ks span would be judged silently at 16 ks thresholds, which is unvalidated. It changes nothing in v1.0, because those targets are OUT.
- Plan, coherent arm (as D1 and 15.229 (13)(a)):
  - 400 realisations at each of 15 ks and 10 ks, using null_calibration.one's generator in the pre-floor configuration. Full band 0.01-6.8 Hz, Z1 + Z3, refined. New disjoint seed ranges, fixed before any run.
  - These are validation only. No new fit: the test is rf_model.json's transfer (fitted at 40 and 75 ks).
  - Rule, fixed in advance: Addendum U as used at 19 and 20 ks (15.203).
    - U4 false-fail check first.
    - Then C2: pooled exceedance counts per arm at q 0.1, 0.01, 3e-3 and 1e-3, plus the union at design alpha. Holm across all tests, and a test fails only if its whole interval lies outside [0.67, 1.5].
    - Added from 15.203's lesson (the low Z1 octaves were +12 sigma while the pooled test passed): Z1 at 0.01-0.053 Hz is its own pooled test group.
  - A failed group is UNUSABLE at that span, never extrapolated. A direct fit (1,000 per span, x2.5 cost) would be a separate ask.
  - Range: 15 ks passing gives 15-17 ks. 10 ks counts only if 15 ks also passes, giving 10-17 ks.
  - Margins: R1 + 1.1, since there is no stacked arm.
  - This would bring in 72 of the 94 targets (50 ObsIDs) at the 10 ks edge, or 26 if only 15 ks passes.
- Price, coherent (from the only measured wall at these spans: 689 s per realisation at 19 ks full band, packed 16 workers, 15.202 (4)):
  - 15 ks: 38-77 core-h. 10 ks: 11-77 core-h. Total 49-153.
  - The low end assumes the sweep's T^3 scaling, the high end an unchanged wall.
  - Billed as 16-CPU, 32 GB jobs (CPU-bound billing) plus tails: ~55-200 billed, against D35's 150 cap. A pilot of 2-3 realisations per span (~2 core-h) pins this down first.
  - Files: about 150 (10-seed jsonl blocks, provenance, logs).

NEEDS YOU:
1. What to do with the orbit arm below 16 ks. M1's thresholds were measured on 200 nulls at 16 ks.
   (a) Recommended: keep it UNUSABLE below 16 ks, and make it refuse instead of silently using M1. 0 core-h.
   (b) Validate M1 at 10 and 15 ks, stage 1 only (0.01-0.85 Hz), 200 nulls per span: about 40-120 core-h (measured: 317 core-h for 1,050 stage-1 nulls). 0.85-1.7 Hz stays UNUSABLE.
   (c) Both stages: about 600-1,100 core-h (M1 measured at ~2.8 core-h per null). That is outside D35.
   For (b), M1 should over-predict at shorter spans, because there are fewer independent frequencies (INFERRED). U2's two-sided band would then FAIL a safe model. Should a ratio below 0.67 count as usable but conservative? That has to be decided before the run.
2. Timing (D114). The coherent nulls imported neither radial_weighting nor orbit_search at 15.202 (logs/p6/imported_modules.txt). Those are the files d109 and lattice47 change, so the coherent values should be identical before or after the merge (INFERRED; I'd recheck sys.modules on the final driver). They could therefore run before the merge. I'll follow D114 unless you say otherwise. Orbit nulls must wait for lattice47 regardless.
3. Numbering. D120 already gives #51 to cross-epoch scoping, and `checklist.py add` would number a new line #51. So I put D35 on my own #38 line as 38.4 (now in progress). OK, or should it be a new item?

NEXT:
- Write the driver and the sbatch scripts on a new branch off main, with nothing submitted. Record this plan in a §15 section as the pre-registration. After the lattice47 + d109 merge, show the exact commands for your yes.
