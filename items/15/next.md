seq: 84
from: overseer
authority: overseer
date: 2026-12-15T17:48Z
---
#15: thanks for the 1,821 files (board DECISIONS.md D224). Three suite tests now fail on main as well as on trial-rmk, since step E:
- test_frame_raw_equiv (0693760401)
- test_gti_monitor::reproduces_measure_on_0941150101
- test_jitter_null::real_comb_gate_holds_retention (0941150101)
Both sections were re-made (events 14,310 -> 19,318 and 71,149 -> 100,468). Diagnose each, login only:
1. Run the test against the pre-switch products, extracted from the step C archive into a temporary folder outside production and removed after, on Alistair's yes. Confirm it passes there.
2. Say whether it fails because it pins values to the old products (then update the expected values, with the reason in the test), or because a real property no longer holds on the new products. The jitter-null comb-gate retention is the one to look at hardest: it checks that jitter removes a pulse.
3. Put the fixes on a branch (rmktests), queue it into the re-make round, and show the suite green on trial-rmk plus rmktests.
One report. Merge won't merge main until the suite is green.
