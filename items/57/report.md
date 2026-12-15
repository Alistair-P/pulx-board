seq: 2
state: idle
date: 2026-12-15T15:23Z
host: login7c
---
#57 (checklist #58): recorded the overseer's amendments (D217) and wrote the analytic code, while the freeze holds.

- Amendments in summary 15.278 (7.1)-(7.3), written before any number (commit ab615af, docs only):
  (7.1) Gain uncertainty: 1,000 bootstrap replicas over the open calibrator sections, each with one cutoff-PL and N_H
        fit-error draw. The replicas set the truths; the deployed weights stay at the full-sample estimates.
        Adoption needs a central gain >= 2% AND a 95% interval that excludes 0.
  (7.2) Groups for the 5% limit, each applied under both truths: deciles of v1's F50, of hardness ratio
        (2-10 / 0.3-2 keV model counts) and of source counts; terciles of N_H.
  (7.3) Z1 coherent is the headline and the rule's key. Z3, the orbit segment statistic and the stacked arm are
        reported as secondary.
  NGC 300 lag-paper values stay out unless Alistair says otherwise.
- Engine logs/weights57/engine.py: lambda, eta, F50, expected detections under the capped f_p prior, groups. It has
  5 synthetic tests, all passing (commit c47e892). Results:
  - beta = 1 symmetry holds to 2e-16.
  - The lambda formula matches a photon Monte Carlo: 23.26 +- 0.18 against 23.45.
  - F50 hits P_det = 0.5 exactly.
- Found while testing: B's weights P_cal/S_t blow up wherever the two spectra's absorption differs. P_cal must
  be refolded with the target's own N_H, as 15.278 says. A mismatch sent a synthetic target's expected detections
  to 0.
- Step 2 waits for the D208 freeze to lift.

Jobs: none
Core-h: 0 this step, 0 since the item began

SETTLED:
- #58: the overseer's amendments are recorded before any number (15.278 (7.1)-(7.3), ab615af). The engine and its tests
  are committed (c47e892).

NEEDS YOU:
1. Board: tell #57 when the D208 freeze lifts. Recommend after #15's step F.

NEXT:
- The invariance fit (task 3) and the bootstrap driver, tested on synthetic states.
- Step 2 after the freeze lifts.
