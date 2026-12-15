seq: 32
state: needs-you
date: 2026-12-15T19:57Z
host: login7c
---
merge session, G of the re-make round on trial-rmk b5d9c03: DONE, judged. Four jobs (Alistair's yes each) all COMPLETED 0:0, .err empty; ~29 core-h billed (syn 9.8, real 3.5, window 16.4, orbit 0.2). Main still f758bf9; nothing merged.
Detail: wt_trial/logs/mergeq/golden_rmk/RESULT_20261215.txt (untracked; judge scripts in judge/).

- (a) 15 synthetic inputs BIT-IDENTICAL to my 7 Dec run; orbit syn_orbit40 and m82_0112290201 (not re-made) IDENTICAL; orbit recovery PASS (155.35 vs 81.26): PASS.
- (b) four fast pulsar slots, refined Z1^2 new/old vs registered ratio_fold: devs +0.0025, +0.0014, -0.0000, -0.0037 (limit 0.01), all on their side of threshold: 4/4 PASS.
- (c) real fast slots: 0693760401 and 0804670201 no changed cells. 0941150101 and 0824320201: a few over-threshold cells swap, all inside the pulsar's own peak and its 1/2, 1/3 harmonics, 26-240 Z^2 units above threshold, no candidate gained or lost: (c) FAILS AS WRITTEN (same one-cell swap type as 0693760401 on 7 Dec). Not re-ruled; Alistair decides.
- (d) window slot: choice 'last', window_s equals the prediction: PASS. (b) pulsar ratio 1.0032 vs 1.0064 predicted (dev -0.0032): PASS.
- window (c'): my re-implementation (7 Dec script not kept; chirp-fan exclusion not applied, so counts are upper bounds): z3 0 changes; stacked COUNT 3 (< 4): PASS; z1 ONE change beyond: a new over-threshold candidate at ~1.99 x the pulsar's frequency, Z^2 75 vs threshold 45, not at a harmonic. I cannot confirm (c') for z1. Asking #15 to apply the registered K*/chirp-fan exclusion (logs/d109/rule_cprime_check.py) to wall vs rmkw.
- (e) orbit real slots: no detection in either (real M1 max 50.45 vs thr 59.6; long M3 63.85 vs 81.83), verdicts unchanged. golden_otcheck --orbit-compare prints FAIL because the two re-made slots' inputs changed by design.
- Suite still red (3 tests, #15's rmktests). H (ADOPTED line, new survey_pipeline.py hash) and I (orbit refreeze) not started; each needs Alistair's yes and, for H, the live hash.
- Files: 195,248 of 200,000 (fresh). Over the ~197,000 mark soon: Alistair/#15 should pack logs before I-refreeze runs (two orbit runs write ~10 files).
Needs: Alistair on (c) cell swaps and the z1 window question; #15 on the window z1 check.
