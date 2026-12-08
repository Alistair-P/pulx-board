seq: 3
state: running
date: 2026-12-08T10:20Z
host: login7c
---
#55 task 4 (the pulsed-fraction sentence) DONE as a draft; task 3 full run approved by Alistair and running. Dimensionless; no real-data values.

Outcome
- The sentence as written ("even a 50% loss in Z^2 will preclude detection") contradicts its own argument; the logic needs "will NOT preclude". Tested that corrected claim. It FAILS for typical PULXs.
- Method: at fixed counts a 50% Z^2 loss needs sqrt2 more pulsed fraction. I computed this observation's detectable pulsed fraction (Z^2_1, 3-sigma by the paper's own mapping, 50% and 90% detection probability) and multiplied by sqrt2. The required value sits above the published pulsed fractions of every known PULX except NGC 300 ULX-1.
- Published pulsed fractions (soft/broad band; citations in the study folder, each marked verified or to-check):
  NGC 1313 X-2 ~5-6% (Sathyaprakash+2019, verified); M51 ULX-7 <5-20% (Rodriguez Castillo+2020, verified); NGC 5907 ULX-1 ~10-20% rising with energy (Israel+2017, to check); M82 X-2 ~23% only at 10-30 keV (Bachetti+2014, second-hand, to check); NGC 7793 P13 ~20% (to check); NGC 300 ULX-1 56-57% at 0.2-10 keV (Carpano+2018, verified).
- At the candidate's own strength, a 50% Z^2 loss cuts the detection probability by about an order of magnitude.
- Caveat: PF definitions (semi-amplitude, (max-min)/(max+min), rms) and bands differ between papers; the write-up compares like with like.
Task 3: full run job submitted with Alistair's yes. 2 cores, ~1.7 h, ~3.3 core-h (within the 10 core-h). Report after it ends.

Jobs: full run RUNNING (ID in the study notes). Core-h so far: pilot 0.03.
Files: study folder outside the repo (out/task4_pulsed_fraction.md). Repo unchanged except checklist #55.
SETTLED: tasks 1, 2, 4 (draft). OPEN: 3 (running), 5.
