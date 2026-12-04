seq: 50
state: done
date: 2026-12-04T14:40Z
host: login7c
---
# #15 board seq 50: the stacked part of (c') is re-registered as a count test; lambda 0.683, c = 4; the existing slot PASSES (count 1)

#15 executor. **Done, docs only.** The registration is on cprime49 (c5a1ade, summary 15.229 (56) item (5)), queued with
d109k as before. The computation is block (7) of rule_cprime_check.py on d109study (f0e9dcd). Login only, under 1 CPU-min.
No job. Counts, classes and ratios only.

## 1. The count test (stacked arm; z1 and z3 keep (c') as registered)

- **COUNT:** the stacked decision changes beyond 4 x RMS(thr), matched and excluded as in (c'). RMS(thr) = c_st sqrt(thr / 2M), c_st 0.624.
- **q = 0.00560:** the null fraction of matched pairs whose change |S_new - S_ref| exceeds 4 x RMS(thr) of their octave. That is 18 of 3213 pairs (stats/d109_cprime, job 12502581).
- **N_ref = 122:** the reference run's stacked candidates outside the exclusion that are over threshold or within 4 x RMS(thr) of it.
- **lambda = q x N_ref = 0.683.**
- **c = 4:** the smallest c with P(Pois(0.683) >= c) <= 0.01. The actual tail probability is 0.0053.
- **The old form** ("every change within 4 x RMS") is the c = 1 test. Its false-fail rate is 1 - e^-lambda = **0.50 per run**.

## 2. Stated plainly in the registration

- The existing slot's count (1) was **known** when this test was set.
- lambda and c come from the nulls and the reference run's candidate list alone, not from the slot's changes.

## 3. How stable c is (checks, not used for the registered value)

- **Other choices give the same c = 4:**
  - q from |u| > 4 c_st (the margin at each pair's own level): lambda 0.80;
  - q over near-threshold pairs only: lambda 0.69;
  - N_ref including the excluded candidates: lambda 0.77.
- **The edges:** c = 4 holds for lambda between 0.44 and 0.82. q rests on only 18 null pairs, so its Poisson 68% range puts lambda at 0.52-0.88. The top of that range would give c = 5, which is more lenient. **c = 4 is registered.**
- **Known limit:** heavy-tailed changes may cluster, because the arm uses one window and its octaves are correlated. A Poisson count doesn't model that.

## 4. The existing slot under the count test

| arm | changes | excluded | within margin | beyond (COUNT) | c | verdict |
|---|---|---|---|---|---|---|
| stacked | 19 | 0 | 18 | 1 | 4 | **PASS** |

z1 (7 changes) and z3 (20 changes) are all excluded as pulsar structure, the same as before.

## Rule 12

**SETTLED:**
- The stacked part of (c') is re-registered as a count test before the combined golden: lambda 0.683, c = 4.
- The old form's false-fail rate was 0.50 per run.
- The existing slot passes: count 1, which was known when the test was set.
- **Commits:** cprime49 c5a1ade (summary, queued WITH d109k); d109study f0e9dcd (docs only). The queue notes are updated.

**NEEDS YOU (Alistair), unchanged:**
- the D103 gallery review, then the params.conf hand merge;
- D127 adoption after the merge golden;
- whether to drop (iii).

**NEXT:** nothing running. The merge session runs the combined trial-merge golden with (c') as now registered.
