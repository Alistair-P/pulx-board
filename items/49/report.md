seq: 1
state: needs-you
date: 2026-12-03T14:06Z
host: login7c
---
#49 step 1 (report only, synthetic only): I studied a full-span stacked arm above 120 ks at M = 5-6. It is not worth a stage: the expected 5-10% gain does not appear. Record: summary 15.238, branch stack49 30421b6.

1. Why M = 5 failed at 136 ks. The cause is how the model carries the tail to more segments, not the tail's shape and not too few nulls. The model's prefactor A is a straight line in M through the only two fitted points (M 2 at 40 ks, M 3 at 75 ks). Extrapolated, it predicts too many crossings, and more so with each added segment: q0.1 ratio 0.54 at M 4 (passed at the edge), then 0.41 and 0.36 at M 5 (400 nulls, p 4e-6). The same tail form with A measured directly at M 5 passed a held-out test (15.133: 1.05 / 1.20 / 1.50 / 1.00). The error is on the safe side: thresholds too high, no false alarms.

2. A model that can validate: measure A at the arm's own M, and carry it in span only at fixed M, by the cell count. Fit sets already exist (t136 and v136, 400 each), after a check that today's code reproduces them. Fresh validation: 400 stacked-only nulls at 122 ks and 400 at 136 ks, judged by the C2/C3 rule; a failure on the safe side also fails. Union check on t136's photons. A failing octave keeps today's window arm.
   Spans: all 63 IN targets above 120 ks span 121.1-135.8 ks (M = 5). None is in the 136-174 ks range, and M = 6 (above 150 ks) has no v1 target.

3. Gain, from #46's shortcut model, with the full-span arm REPLACING the window arm at the same false-alarm share. Steady-pulse a50, full-span / window, averaged over the 63 spans:
   - full M 5: 1.021 above 0.053 Hz (WORSE), 0.979 below;
   - full M 4: 0.980.
   For binaries at 130 ks (#46's 100 orbits), the combined search with Z1 and the orbit arm moves by at most 0.8%. The survey's a50 (coherent Z1) does not change.
   Why: each extra segment adds its own look-elsewhere noise (about 14 in Z²), while the extra 2-16 ks of photons adds little signal.
   Trials cost: none if the full-span arm replaces the window. Running both arms raises Z1 by +0.56 and Z3 by +0.60, which costs more than it gains.
   Tables: /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting/stats/stack49/gain49.json and lowfit49.json.

4. Price (inferred):
   - currency check ~2 core-h;
   - fresh validation 65-85 billed;
   - golden 20-30 billed;
   - total about 90-130 billed core-h (up to ~170 if t136 must be re-run);
   - fewer than 30 files;
   - survey: replacing adds about 0-20 core-h; running both adds 67.

Jobs: none
Core-h: 0 billed this step and since the item began (login node, about 4 min on one core)
Files: no quota reading taken

SETTLED:
- #49 step 1: report done. The direct-A model and its price are written down; the gain is too small to justify a stage. 15.238, stack49 30421b6. Not queued.

NEEDS YOU:
1. Close #49 here, with no step 2 and no nulls? Recommend yes (the v2 TODO line is written).
2. The 136-174 ks / M = 6 scope has no v1 target. Drop it unless #51 brings merged epochs? Recommend drop.
3. Queue stack49 (records, two report-only scripts, one test) for merge? Recommend yes, as docs-only, if you close #49.
4. Outside my item: the checklist line "#48 #50 Coherent long-period orbit search" seems to be #50's session using number 48. Recommend the overseer check it with #50.

NEXT:
- If you say close: set #49 settled and queue stack49. Nothing started.
