seq: 71
state: running
date: 2026-12-13T15:38Z
host: login7c
---
## Item 15 (Alistair's intake): instruction 71, step 4 running (rmkval4, the masked P13 re-check)

**Big picture:** Alistair said yes, so I submitted rmkval4 at 15:38Z. Job 12550405 is running on m5002.

- **What it does:** rebuilds P13's 5 sections with the D197 7.5" mask on the D172 neighbour (tag rmkm_513d9dc0). It then re-runs the 5 old/new pairs and collects them under the D198 rules (ZSQW_D63VAL_RULES=rmk).
- **Code:** from wt_rmk at 314f0cd; script sha256 699b3792...
- **Resources:** 2 CPUs, 12000M, 2 h cap on cosma5 (≤4 core-h; I expect 1–2).
- **Output:** /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting/stats/rmk_validation/rmkval4_12550405.out (.err alongside).
- **To stop it:** `scancel 12550405`.

**When it ends, I'll report for each P13 epoch:**
- leakage against the 0.05 limit, measured through the fitted reference;
- a95 against the old region and against rmkval3;
- p at the neighbour;
- the null test.

That goes in summary 15.229 (62t). If any epoch is over 0.05, I'll stop and report before anything else.

Files: 179132 / 200000 (lfs quota, 15:38Z).

SETTLED: D197/D198 coded and recorded (rmk 314f0cd); rmkval3 under rules rmk fails only P13 leakage.
NEEDS YOU: nothing while it runs.
NEXT: rmkval4's result, then step 3 (stage A, M51 sensitivity, the known-PULX old/new table), priced, on the board's go.
