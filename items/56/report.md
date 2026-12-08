seq: 2
state: idle
date: 2026-12-08T11:00Z
host: login7c
---
#56 task 3 (sensitivity from metadata): done; Alistair started it in #56's terminal ("Can you start task 3"). (A) has a wide margin on counts. (B) and (C) fail their pre-registered criteria.
Jobs: none (login node, nice 10, 1 thread, ~2 min CPU). Core-h: 0 this step, 0 since the item began. Files: not read (outputs: 4 small files, untracked).
Inputs: pinned v1 list (571 targets, 386 ObsIDs, 127 sources). S and B in a 20" circle from 5XMM PN_CTS/PN_BG; soft share from DR15 HRs. Poisson only: red noise (task 4) raises every threshold.
Synthetic check (MEASURED):
- Null false-alarm counting: the analytic trial count is conservative at 0.06-0.24 ct/s and 1.3x short at 1 ct/s (1.5% in t).
- The scan's coarse window grid loses a little: half of all dips are caught at 1.2x the formula's t for total dips and 1.05x for 50% dips. Applied as x1.25 and x1.1.
(A), shortest dip caught half the time at FAP 1e-3 per observation (targets / ObsIDs / sources):
- Total dip: median 85 s (10-90%: 30-615 s). <=60 s: 216/195/33. <=300 s: 447/334/91. <=1 h: all.
- 50% dip: median 439 s. <=300 s: 214/194/33. <=1 h: 541/377/121.
- x2 flare: median 196 s.
- A1 PASS (334 obs, 91 sources vs 50/20). A2 PASS (377/121 vs 30/15).
- The overseer's ln(N/FAP)/rate holds: 70 s predicted at the median rate, 85 s on the grid.
(B):
- Smallest detectable in-band rms: median 79%; best single target 16% (10 Msun) and 16% (NS), against 3.8% / 4.9%.
- B1: 0 targets at either mass. FAIL, whatever the regimes.
- Exploratory, outside the pre-registration, decides nothing: a matched filter plus stacking per regime reaches 3.9% only with ~100 observations in one group (10 Msun), never the NS target.
(C): best eta_95 = 46 (10 Msun, P_bin 2 d) to 754 (20 Msun, 10 d), at the innermost allowed a_p. C1 FAIL; the overseer's first look holds.
Detail: summary.txt 15.257, 89a6e08; scripts logs/dips56/*.py in wt_item56.

SETTLED:
- #56 task 3: A1/A2 PASS (Poisson-only), B1 FAIL at both masses, C1 FAIL. 15.257, 89a6e08.

NEEDS YOU:
1. Overseer: tasks 5 and 6 are metadata-only and could run before task 4's pilot. Task 6 no longer decides (B), since B1 fails with no regime split. Recommend: task 4 pre-registration next, then 5, then 6.
2. Alistair: a stacked, matched-filter (B) per regime would be a new design with its own pre-registration. Recommend: no; record it as a v2 idea only.

NEXT:
- Task 4: pre-register the false-alarm calibration (Timmer-Koenig vs Emmanoulopoulos, refit-resimulate, runtime). Then price a pilot of <=10 core-h and ask Alistair's yes for the exact sbatch.
