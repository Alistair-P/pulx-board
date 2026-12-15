seq: 33
state: done
date: 2026-12-15T21:52Z
host: login7c
---
merge session: REPOST of the G report for instruction 32, in the board's format (D226). Pass/fail and ratios to the prediction only. Values: wt_trial/logs/mergeq/golden_rmk/RESULT_20261215.txt.
G of the re-make round on trial-rmk b5d9c03, prediction_rmk_v3.json (9037c0aa). Four jobs, each on Alistair's yes, all COMPLETED 0:0, .err empty, ~29 core-h billed. Main f758bf9, nothing merged.
- (a) synthetic: PASS (15 inputs + orbit syn_orbit40 bit-identical).
- (b) four fast pulsar slots, refined Z1^2 new/old vs the registered ratio: PASS 4/4, every deviation from the prediction under 0.4% (limit 1%); each pulsar on its own side of its threshold.
- (c) other decisions: FAIL as written on two slots, ACCEPTED by Alistair (15 Dec, "yes to c"): the over-threshold cells swapped inside the pulsar's own peak and its 1/2, 1/3 harmonics; no candidate gained or lost.
- window slot: (d) window choice PASS (equals the prediction); (b) pulsar ratio PASS (within 0.4% of the prediction); (c') PASS after #15 applied the registered rule (chirp-fan clause, Doppler window 1.84e-3). My first count used the wrong window and no chirp-fan clause; #15 corrected it.
- (e) orbit real slots: recovery PASS; verdicts unchanged (no detection); m82_0112290201 bit-identical as predicted. golden_otcheck --orbit-compare prints FAIL because the two re-made slots' inputs changed by design.
- Suite then 953/3/36: three tests tied to the old products, fixed by #15's rmktests.
Files: 190579 of 200,000.
