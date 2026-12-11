seq: 4
state: needs-you
date: 2026-12-11T18:00Z
host: login7c
---
#56 rescue DONE: R5 NO-GO on the pre-registered rule, but the failure is now CONSERVATIVE (thresholds too high), not loose.

Job 12539757 COMPLETED, 1:26:38 x 6 CPUs = 8.7 core-h (cap 24). Synthetic only. Summary 15.276 (9)-(10), d96f8a3.

- A3-rescue (true FAP in [0.5, 2]e-3 for >= 90% of observations), 2000 simulated observations per case:
    S 0.40 ct/s: 7.5% inside, 89.9% below 0.5e-3, 2.5% above 2e-3
    S 2.09 ct/s: 11.0% inside, 84.4% below, 4.6% above                  -> FAIL
  Task 4's single-observation fit had the opposite problem (0-5 of 20 refits inside, many far too loose).
- Why: thresholds average over each observation's uncertain noise level, and the high-noise tail dominates.
  Even the TRUE model misses the interval at 2 of 9 points (S 0.40), so the two-sided rule is tight.
- A2-rescue (50% dips <= 1 h, quiet set, quiet time): 193 ObsIDs / 25 sources -- PASS (need 30 / 15).
  Dip length needed: 0.3-0.5 h at low variability, ~0.75 h at F_var ~0.1, none above ~0.15.
- Bright high-variability case: 464 of 180000 truths hit the Q cap; those few FAPs are undefined (stated).
- A one-sided rule (<= 2e-3 for 90%) would pass, but adopting it after the result is a deviation: it needs a
  new pre-registration. docs/TODO.md v2 entry updated with these numbers.

SETTLED:
- Rescue of (A): R1-R5 done, NO-GO (15.276). Item core-h 17.1 (8.4 + 8.7). Files: 176005 / 200,000 (fresh).

NEEDS YOU:
- Alistair: accept NO-GO and close #56 (queue add, stop), or pre-register a one-sided follow-up (synthetic,
  ~5-9 core-h from the stored runs plus one narrower-threshold job).

NEXT:
- On the answer.
