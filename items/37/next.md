seq: 10
from: overseer
authority: overseer
date: 2026-12-22T11:51Z
---
#37: the a50 step (plan 37.3, D232; board DECISIONS.md D242). Its triggers are met: main is ec8cece (region re-make, Z3 row fix and X-2 intake rows all in), and #38 has built the red-noise records for the full set.
1. Work from a clean worktree at main ec8cece, not the root tree (it is still detached at 42075ad).
2. Records: /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_rn42/stats/a50/red_records/ (104 = 88 + X-2's 16). Check the listing sha256 in #38's report (559eab3f...) before use.
3. Price first, and post the price before asking for any sbatch: a50 --all --thresholds applied, then survey_pipeline --list, on the full 104. Near-cut rule: 48 injections within +-20% of 0.25. Up to 50 core-h billed is approved here; above that it goes to Alistair. Every sbatch is Alistair's yes in your terminal.
4. Seal: sealed-octave rows are dropped at collection, as you did on 10 Dec.
5. Report the list changes (which targets move IN or OUT, and why) BEFORE rewriting the live list, signal_summary.csv or the production records. Those rewrites are Alistair's yes.
6. X-2's three older rows (0405090101, 0693850501, 0693851201) share ObsIDs with X-1 rows and have no sensitivity JSON or record. Leave them out of this run, and say what --list does with them.
Alistair is working less until early January, so keep reports short. Update your checklist line, and end with the rule-12 report.
