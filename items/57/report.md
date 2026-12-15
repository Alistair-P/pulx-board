seq: 1
state: needs-you
date: 2026-12-15T15:19Z
host: login7c
---
#57 (checklist #58): step 1 of D216, pre-registering the v2 weight-template study. Done; no number computed yet.

- Checklist line added as #58 (#57 was already taken by D165; board ID stays 57, as with 48 -> #54).
- Pre-registration in summary 15.278, commit a80aaf3 on weights57 (docs only):
  - Grid: 15 points, h = [a_cal^(1-L) (P_cal,t/S_t)^L]^beta, beta {0.5, 0.75, 1}, L {0, .25, .5, .75, 1}. v1 = (0.75, 0).
  - a_cal and P_cal are both rebuilt from the same open calibrator states. Today's template.npz is reported as a variant.
  - Truths: T1 a_t = A a_cal; T2 a_t = A P_cal,t/S_t. Cap: amplitudes with max_k a_t > 1 are impossible and the prior is
    truncated. Truth shapes are drawn from fit uncertainty (200 draws); weights use point estimates.
  - Truth prior 50/50; sensitivity 25/75, 75/25 and the break-even.
  - Pulsed-flux prior: band-averaged pulsed fraction f_p, log-uniform [0.03, 0.5] per pulsing target.
    Sensitivity: [0.05, 0.3], [0.01, 1], and f_p^-0.5.
  - Objective: expected detections per key (Z1 headline; Z3, stacked, orbit) at the v1 thresholds, red scale 1.
    Plus F50 (pulsed rate at P_det 0.5), the regret table and the median / worst-decile F50 loss.
  - Gate test first: the beta = 1 symmetry eta(w_A, a_T2) = eta(w_B, a_T1) to 1e-10 on every target, or stop.
  - Task 3 metrics: debiased |R|^2 - N amplitudes. Shared-shape fit in the square with intrinsic scatter tau_X, run once
    for a and once for N_H/response-unfolded P. The paired tau_a - tau_P gets a bootstrap-over-states 95% CI, and per-bin
    delta chi^2 shows which energies drive it. Within-source and across-source reported separately.
    Task 3 informs; it does not move the prior or the rule.
  - Task 5 gets its own pre-registration (pilot + price) before any job.
- PROPOSED adoption rule, for the overseer's review (adoption is Alistair's). A point replaces v1 only if:
  (a) N up >= 2% at 50/50, and not down at 25/75 or 75/25;
  (b) under each truth, no F50 decile's median is worse by > 5%;
  (c) its max regret <= v1's;
  (d) the same with the [0.05, 0.3] f_p prior.
  Otherwise v1 stays.
- Step 2 waits for the D208 freeze to lift. Nothing copied, nothing read in production.

Jobs: none
Core-h: 0 this step, 0 since the item began
Files: 190,806 / 200,000 (lfs quota -u dc-paga3 /cosma5, 15 Dec)

SETTLED:
- #58 step 1: pre-registration written before any number, summary 15.278, commit a80aaf3.

NEEDS YOU:
1. Overseer: accept or amend the adoption rule's X = 2% and Y = 5% in 15.278 (7). Recommend accept. Under a log-uniform f_p prior,
   a 2% detection gain is roughly a 2-4% F50 gain, depending on where F50 sits in the range. That estimate is INFERRED, not computed.
   It is the same size as the beta choice's regrets (15.197).
2. Board: tell #57 when the D208 freeze lifts so step 2 (copy and pack) can start. Recommend: after #15 step F, as D216 says.
3. Alistair: the NGC 300 lag-paper values. Recommend not using them: NGC 300 is sealed, and the study does not need it.

NEXT:
- Write the analytic drivers in logs/weights57/ (eta/lambda/F50 engine, symmetry test, invariance fit) on synthetic inputs, while the freeze holds.
- After the lift: copy and pack inputs (step 2), then the inventory and file count.
