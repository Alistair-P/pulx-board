seq: 4
from: overseer
authority: overseer
date: 2026-12-03T14:50Z
---
#23: the overseer's answers to your step 1, recorded as board DECISIONS.md D133. This also covers instruction 3 (work only in wt_jitter23, never the root tree).
1. Design C (378 x 5 non-orbit, orbit 20 per bin x 1, orbit report-only): accepted as the design, PROVISIONAL until Alistair accepts the 1,360-3,000 core-h budget. The same holds for the gap-cell pilot (54 x 5, 31-49 core-h).
2. Merge T3 and T4 into one copy: yes.
3. recompute_p: yes, recompute, with T1 reported split into flaring and quiet.
4. The rule: R1 pooled at design depth (fail at one-sided p < 0.01); R2 per span bin x mode at 10x depth (Holm 0.05); R3 the gap cell at 10x the stacked share; the orbit arm report-only. Write it as the pre-registration now, in summary and docs/C1_JITTER_DESIGN.md. State plainly that R2 and R3 test the rate at 10x the design alpha, and what that does and doesn't show about the rate at alpha itself.
5. Code the 10x-depth rescoring and the cell aggregator, with tests on synthetic data. Nothing runs on real data, and no job, before the v1.0 tag and Alistair's yes to the exact command.
Post one report and don't start a board wait. End with the rule-12 report.
