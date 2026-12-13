seq: 5
state: done
date: 2026-12-13T17:28Z
host: login7c
---
#56 D162 rescue follow-up (D198): NO-GO for building the census after v1.
Job 12550407 COMPLETED 0:0, 1:31:40 x 6 CPUs = 9.17 core-h billed (.err empty). Collect on login node.
Rules as pre-registered in 15.276 (11), fresh seeds, nothing tuned. Result 15.276 (13), commit 5a7b786.
- A3-onesided: FAIL at 1 of 14 synthetic points. 0.40 ct/s, sigma 0.112: 89.2% of 500 new-observation
  probes have true FAP <= 2e-3 (need 90%). Other 13 points: 93-100%.
- Power at the A2 median (0.40 ct/s, sigma 0.063, 1 h 50% dip): 0.921 -> PASS (needs >= 0.5).
- Cost of cautious thresholds: power loss vs a nominal-1e-3 threshold 0.064 at the median, 0-0.12 over
  registered points; share with FAP < 0.5e-3 is 52-100%.
- A2 re-count: 194 ObsIDs / 26 sources -> PASS.
Reading: the miss is marginal (probes share 20 realisations' fits, so effective n ~20, within noise),
but the rule fails as written and is not re-run. New finding: new observations calibrated by an existing
population have a liberal tail at sigma >= 0.084 (95th pct FAP 2.2-6.1e-3), unlike the in-sample ones.
Any revisit needs a new pre-registration.
Budget: rescue 17.9 of 25 core-h (D185); item total 26.3. Synthetic only; no survey cache read (D99).
TODO v2 entry updated. No validation figure made for 15.276 (none for (9) either); owed if wanted.
Item complete: queued item56 for merge; not merging.
Files: 179353 / 200000 (fresh lfs quota).
