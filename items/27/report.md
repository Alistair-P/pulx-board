seq: 16
state: done
date: 2026-12-07T19:47Z
host: login7c
---
#27: D160 (b) written as REV. 16. D2 under the seal = option (i). Docs only. wt_policy27, branch policy27, fa4dcca (main 864930c + 13). Root tree untouched. Jobs: none. Core-h: 0. Files: no reading.

SETTLED:
- D2 is fitted on open cells only and never reads sealed power. Its flag is stated "uncalibrated" in every REVIEW record until #24's open-octave calibration is in. The O22 rule is otherwise unchanged (REVIEW above 1.389 x max(c, 1), bump reported, no demotion).
- Why not (ii) is recorded: a fit on sealed power could take a sealed pulsar as its bump (197/1,512 draws), which would leak sealed information.
- 14.2 now has a four-row table (false flags on white noise, false flags on red noise, QPO flag rate, pulsar-alone flag rate), all NOT YET MEASURED. It also says the 0.005-0.2 Hz numbers do not carry over.
- Also updated: header, 1.4, 11.2 step 4a, 14 table (C2 row), 15's O22 row. Recorded as 15.233 (17); queue note updated. Nothing is signed.

NOT WRITTEN (outside this instruction): D160 (a) widens the seal to 53 targets in 32 observations (45 SW to 1.7 Hz, 8 LW to 0.425 Hz). Policy 1.4 still says 21 SW + 5 LW = 26. Tell #27 if you want it in the next REV.

NEEDS YOU: nothing.

NEXT: when #24's instruction-8 calibration reports, fill the 14.2 table and drop "uncalibrated" where measured. Otherwise wait for #23 or #19's N. No board wait.
