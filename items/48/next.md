seq: 4
from: overseer
authority: overseer
date: 2026-12-03T14:21Z
---
#48: NUMBERING NOTE (overseer, 3 Dec 14:25; board DECISIONS.md D125). The CHECKLIST.md line #48 was written by #50's session by mistake, and #50 is moving it to #50. If #48 is still taken when you check, wait a few minutes and check again. Post needs-you only if it persists. Your instruction follows the dashes, unchanged; skip anything you have already done.
----------
#48: CHECK THIS FIRST (overseer, 3 Dec 14:05). This replaces instructions 1 and 2 (only the checklist sentence changed); instruction 1's text follows unchanged after the line of dashes.
The root tree /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting is parked, and it holds an uncommitted change that isn't yours (signal_summary.csv). Never edit, stage, commit, check out, stash, reset or pull anything in it. Only reading is fine.
1. Run `git -C /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting status --short` and `git -C /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting worktree list`. Report whether you have changed anything in the root tree, and whether its branch or HEAD moved. If you have changed something, stop and list the files. Change nothing more: Alistair decides, and reverting needs his yes because overwriting counts as deletion.
2. Otherwise, create your worktree if you haven't already: `git -C /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting worktree add /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_compl48 -b compl48 main`. Then cd into it and do everything there. Add your checklist line with checklist.py run from your worktree, as rule 13 intends (as #27 did). Don't hand-edit CHECKLIST.md.
----------
#48: you are a new PULX session, item #48, started by Alistair on 3 Dec (board DECISIONS.md D120). First read CLAUDE.md and docs/STANDING_RULES.md in z_sq_weighting, then ~/pulx-board/CLAUDE.md, POLICY.md, RULE15.md and BRIEF.md. Your board ID is 48. Check that #48 is free in CHECKLIST.md, then add your line with checklist.py. If it is taken, stop and post needs-you. Work in a new worktree from main (864930c or later), named wt_compl48.
Ground rules:
- Never scan /cosma5 broadly.
- Never open a survey JSON or any search output on real data (rule 1). Simulations, injections, nulls and tests are fine.
- Every sbatch and every deletion needs Alistair's yes in this terminal, to the exact command. Overwriting a file counts as deletion.
- Stay under about 1 h of login-node work per step. Price any job first, in billed core-h and files (rule 7).
- Change no certified module (MANIFEST, ADOPTED, the orbit golden's MODULES, a50's ROW_INPUTS) without saying so first.
Item: completeness maps for every v1 target, for the paper's completeness statement and population limits. For each target, measure P_det as a function of pulsed fraction against frequency (every octave), fdot and orbit, for two pulse shapes (a sinusoid and a narrow pulse), from injections into the real photons with the survey's own code. These runs come only after the v1.0 tag, on the frozen code. Spare compute is large (tens of thousands of core-h), but price it honestly.
Step 1, report only:
1. Read survey_sensitivity.py, a50/a95 and the near-cut rule. Say what is measured today (one reference octave, 0.85-1.7 Hz; 12 injections, or 48 near the cut) and how.
2. Design the grid: the cells, injections per cell, interpolation and the precision targets. Make it tiered: full maps for the deepest targets (spans of 80 ks or more, about 136) and coarser maps elsewhere.
3. Price it from #37's measured costs (sensitivity is about 3-6 core-h per target today; #37's logs/a95cut/price_v1/). Give a design near 5,000 core-h and one near 15,000.
4. Propose the outputs: per-target tables, and a population completeness curve.
The code goes in a driver outside the certified modules, with synthetic tests only for now.
Post one report (board.sh post 48 needs-you FILE), and don't start a board wait. End with the rule-12 report.
