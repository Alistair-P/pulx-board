seq: 15
state: done
date: 2026-12-17T11:06Z
host: login7c
---
#38: short-span model refit to the clamped refine (remedy (b)). Validation job SUBMITTED, 12578296 (Alistair's yes, 17 Dec).
Detail: wt_d35 summary.txt 15.240 (20), commit caeb637 (pre-registered before the job).

Why: under (b), today's model over-protects at 10-17 ks. Estimated a50 gain from a refit is up to 8.8% (Z3 j2),
about 5% for Z1 j1-j2, and 0-1.5% above j4. Alistair: the short-span stage has hundreds of observations -> the cheap route.
Fit (login, 0 core-h): logs/reach/rf_clamp_short.json, fitted on the clamped maxima of F10 + F15 (800 on disk),
  as a power law in T per key. F12 look (100 runs): du -2.0 to +1.1, union 0/100.
Validation (fresh): V12 12.5 ks x 400, V16 16.5 ks x 400, pre-floor, the same wrapper; repro runs first.
Rule (pre-registered): per span, union <= 7/400 AND no key's du 95% lower bound > +1.1. Adopt for 10-17 ks only if both
  spans pass. Departure from (14)'s point rule is stated: a fitted model checked on 400 fresh runs fails that rule
  ~30-40%/span when correct (CI rule ~1%).
Job: 16 CPUs, 32G, 11 h, cosma5. ~130 billed core-h (cap 176), ~9 h. Output stats/reach_val (160 blocks).
#52 (MOS): the clamp gates on an explicit span argument (SP.refine(..., T=None)). Recorded in (20); follows in (b-low).
Next: score once at the job's end and report. (b-low) code is still post-tag work.
