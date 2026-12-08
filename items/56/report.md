seq: 3
state: running
date: 2026-12-08T15:20Z
host: login7c
---
#56 task 4 DONE: the dip scan's false-alarm rate can NOT be calibrated from one observation (A3 FAIL); cost is tiny (A4 PASS).

Pilot job 12518242 COMPLETED, 2:06 on 4 CPUs = 8.4 core-h (cap 10). Synthetic only. Summary 15.261, commit 738a224.

(a) Simulators, with the true noise model given: TK (Gaussian) hits the 1e-3 false-alarm rate (0.50-0.95e-3 in
    the three usable cases); E13 is outside in two of three (1.2-4.2e-3). TK selected, by the rule.
(b) Refit from ONE observation, then simulate: refits with the true rate in [0.5, 2]e-3: TK 5, 4, 4, 0 of 20;
    E13 7, 3, 0, 0 (need 18 of 20 in every case). A3 FAIL. True rates spread 0 to 0.07. Cause: one observation
    gets the flux variance to only 0.5-1.2x, and the threshold moves steeply with it (Spearman -0.54 to -0.90).
(c) Cost: ~0.01 core-h per observation, ~4-7 core-h for the whole list. A4 PASS (moot while A3 fails).
Case 3 (1.05 ct/s, 30% rms): no threshold at all; p underflows double precision in 3% of nulls (median -log10 p 119).
Red-noise dip lengths (injections, 50% detected), vs task 3's photon-noise-only values:
    total dips x7 to x41 longer; 50%-deep dips x8 to >x24; at 0.24 ct/s / 30% rms a 50% dip is never found (3 h).
    Task 7 rescales A1/A2 with these, as pre-registered.

SETTLED:
- #56 task 4: A3 FAIL, A4 PASS; red-noise t ratios measured (15.261, 738a224). Item core-h so far: 8.4.

NEEDS YOU:
- nothing now. (Task 7 will set out the options: a population noise model, an inflated threshold, or (A) for
  quiet sources only; each would be a new design pre-registered afresh.)

NEXT:
- Task 5: XMM artefacts from metadata only (counting mode, telemetry gaps, CCD vs global GTIs, bad frames,
  flare time), no job needed.
