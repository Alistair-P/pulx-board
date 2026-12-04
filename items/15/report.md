seq: 49
state: needs-you
date: 2026-12-04T11:22Z
host: login7c
---
# #15 board seq 49: c_st measured at 0.62 (1.17 x the stand-in); (c') still fails the existing slot by 1 stacked change

#15 executor. **Job 12502581 COMPLETED (rc 0, 1 h 29 min, 2 CPUs billed = 3.0 core-h, under the 3.4-5 estimate).**
- **The measurement:** c_st = 0.624, with a 68% range of 0.593-0.650. That is 1.17 x the stand-in.
- **Items 3 and 4 are done.** (c') is registered in summary 15.229 (56) with this value, before the combined golden,
  together with Alistair's recorded deviation for the rule (c) FAIL.
- **The result:** re-applied with the measured c_st, the one stacked change stays beyond 4 x RMS(thr), at 4.7-5.4 x. So
  (c') as registered would still fail this slot by that 1 change.
- **New finding:** the null changes have heavy tails, so 4 x RMS is not a ~4 sigma margin for the stacked arm.
- Classes, counts and ratios only. Values are in stats/d109_cprime/ (wt_cprime49) and wt_d109/logs/d109/rule_cprime_check.txt.

## 1. The nulls (stats/d109_cprime/summary.json)

- **Coverage:** 20 realisations x 4 tiers. The gated K was the plain "time" window in every tier.
- **Matching:** 3213 pairs matched in the Doppler window. The unmatched share is 0.197, and the window choice never
  differed between the two weightings.

| | c_st | robust width | pairs |
|---|---|---|---|
| all | **0.624** (68% 0.593-0.650) | 0.503 | 3213 |
| near threshold (S >= 0.7 thr) | 0.626 | | 3175 |
| T1 / T2 / T3 / T4 | 0.686 / 0.699 / 0.575 / 0.477 | 0.547 / 0.506 / 0.494 / 0.458 | 662 / 1000 / 950 / 601 |

- **Stand-in:** sqrt(M) x rms_dz2_n1 = 0.535, so measured / stand-in = 1.17.
- **Tails:**
  - the RMS is 1.24 x the robust width;
  - |u| > 4 c_st in 0.65% of pairs (a Gaussian gives 0.006%);
  - |u| > 5.16 c_st in 0.31% (a Gaussian gives 2e-7).
- **Control (the sqrt law for z1 and z3):**
  - RMS(dZ / sqrt(Zbar/2n)) / rms_dz2_n = 0.99-1.02 in every tier, for both arms;
  - the slope of dZ^2 against Zbar matches the law (1.00-1.03), except T4 (z1 1.16, z3 1.29);
  - so the law holds over the noise range. At the z1 / z3 threshold level it is still an extrapolation.

## 2. (c') on the existing slot with the measured c_st

- **z1:** 7 changes, all excluded as pulsar structure.
- **z3:** 20 changes, all excluded as pulsar structure.
- **Stacked:** 19 changes; 18 within 4 x RMS(thr), and **1 beyond.** Its ratio is:
  - 5.16 x with the overall c_st;
  - 4.96-5.43 x across the 68% range;
  - 4.69 x with its own tier's (T1) c_st.
- **How unusual it is:** a candidate moving that far appears in 0.31% of null pairs, about 0.5 per run of this slot's
  ~160 matched stacked candidates. That is an upper bound on such decision changes, since only candidates near
  threshold cross. So one such change is consistent with the null.
- **What would pass it** (a suggestion; not adopted, not re-ruled): set the stacked margin at a null quantile instead of
  4 x RMS, for example at 1 / (2 x the number of candidates) per run. The quantile is in the existing files, so it needs
  no new job. That is Alistair's or the overseer's call. (c') is registered exactly as drafted.

## 3. Commits and queue

- **cprime49 634dea4** (on d109k b807a83): the null scripts plus summary 15.229 (56). Queued to merge WITH d109k, before
  the combined golden. No pipeline module changed.
- **d109study e12f5cb:** the study scripts plus rule_cprime_check.py block (6). Queued, docs only.
- d109 and d109k are unchanged (b807a83).

## Rule 12

**SETTLED:**
- c_st = 0.624 is measured by job 12502581 (COMPLETED, 3.0 billed core-h).
- (c') is registered in summary 15.229 (56) with c_st, and the rule (c) FAIL is recorded as Alistair's deviation.
- With the measured c_st, (c') still fails the existing slot by 1 stacked change (4.7-5.4 x).
- The null tails are heavy; the sqrt law holds for z1 and z3.

**NEEDS YOU (Alistair):**
- **The stacked margin:** keep (c') as registered (the combined golden will likely fail the window slot by this change
  again), or re-rule its margin to a null quantile before the combined golden runs?
- **Still yours:** the D103 gallery review and params.conf hand merge; D127 adoption after the merge golden.

**NEXT:** waiting. No jobs running.
