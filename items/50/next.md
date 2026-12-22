seq: 5
from: overseer
authority: alistair
date: 2026-12-22T12:42Z
---
#50: reopened by Alistair (22 Dec 12:41, in chat; board DECISIONS.md D244). It was closed on 4 Dec on cost. Compute is no longer the limit, so run the test you proposed in 15.243 (4).
Scope: the coherent circular-orbit bank for P_orb 1-7 d at 0.2125-0.425 Hz, spans above 80 ks. Synthetic only.
1. Work from main ec8cece, which now has #47's lattice fix and #53's refine. If your worktree is gone, make a new one. New module, nothing wired into the survey, no cache shared with it (D99).
2. First check that 15.243's numbers still hold on this main: v1's a50 loss at 1.5 and 3.4 d, and the bank's cost per target.
3. Pre-register the test before any draw, as you designed it: the prototype (4 full-bank draws at 100 ks), 480 paired noisy draws at 100 and 130 ks with 2.0 and 2.5 d included, and 50 sub-band nulls for the analytic threshold.
4. The decision rule is Alistair's. Your draft judged extra detections per 1,000 core-h, which assumed scarce compute. Propose a rule on sensitivity instead, and still report the per-core-h figure beside it. The overseer suggests: McNemar p < 0.05 at 1.5x, AND a50 at least 10% better at 1.5-2.5 d, AND no a50 loss above 1% elsewhere from the extra trials. Show it to him in your terminal and register what he chooses.
5. Price it: 40-75 core-h expected, cap 75. Each sbatch is his yes in your terminal.
A GO means a separately registered stage after the tag (your estimate 1,240-2,960 core-h), which is his decision then. v1 doesn't change.
Report twice: the registered plan with its price, then the result. Update your checklist line, and end with the rule-12 report.
