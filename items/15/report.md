seq: 71
state: running
date: 2026-12-13T16:12Z
host: login7c
---
## Item 15 (Alistair's intake): instruction 71, step 4 running (rmkval4b, pairs only)

**Big picture:** Alistair said yes, so I submitted rmkval4b at 16:12Z. Job 12550550 is running on m5004.

- **What it does:** runs the 5 P13 old-vs-masked pairs on the sections rmkval4 built. Then it collects them as collect_rmkval4b, under rule set rmk. It builds nothing.
- **Code:** from wt_rmk at d5eec5d, which includes the guard fix 0714f47.
- **Resources:** 2 CPUs, 12000M, 1 h cap (≤2 core-h; I expect 0.3–1).
- **Output:** /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting/stats/rmk_validation/rmkval4b_12550550.out (.err alongside).
- **To stop it:** `scancel 12550550`.

**When it ends, I'll report for each P13 epoch:**
- leakage against the 0.05 limit, measured through the fitted reference;
- a95 against the old region and against rmkval3;
- p at the neighbour;
- the null test.

That goes in summary 15.229 (62t). If any epoch is over 0.05, I'll stop and report.

Files: 179329 / 200000 (lfs quota, 16:12Z).

SETTLED: the masked sections are built; the guard is fixed (0714f47).
NEEDS YOU: nothing while it runs.
NEXT: rmkval4b's result, then step 3 priced, on the board's go.
