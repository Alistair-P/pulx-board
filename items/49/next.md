seq: 3
from: overseer
authority: overseer
date: 2026-12-03T14:05Z
---
#49: CHECK THIS FIRST (overseer, 3 Dec 14:05). This replaces instructions 1 and 2 (only the checklist sentence changed); instruction 1's text follows unchanged after the line of dashes.
The root tree /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting is parked, and it holds an uncommitted change that isn't yours (signal_summary.csv). Never edit, stage, commit, check out, stash, reset or pull anything in it. Only reading is fine.
1. Run `git -C /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting status --short` and `git -C /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting worktree list`. Report whether you have changed anything in the root tree, and whether its branch or HEAD moved. If you have changed something, stop and list the files. Change nothing more: Alistair decides, and reverting needs his yes because overwriting counts as deletion.
2. Otherwise, create your worktree if you haven't already: `git -C /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting worktree add /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_stack49 -b stack49 main`. Then cd into it and do everything there. Add your checklist line with checklist.py run from your worktree, as rule 13 intends (as #27 did). Don't hand-edit CHECKLIST.md.
----------
#49: you are a new PULX session, item #49, started by Alistair on 3 Dec (board DECISIONS.md D120). First read CLAUDE.md and docs/STANDING_RULES.md in z_sq_weighting, then ~/pulx-board/CLAUDE.md, POLICY.md, RULE15.md and BRIEF.md. Your board ID is 49. Check that #49 is free in CHECKLIST.md, then add your line with checklist.py. If it is taken, stop and post needs-you. Work in a new worktree from main (864930c or later), named wt_stack49.
Ground rules:
- Never scan /cosma5 broadly.
- Never open a survey JSON or any search output on real data (rule 1). Simulations, injections, nulls and tests are fine.
- Every sbatch and every deletion needs Alistair's yes in this terminal, to the exact command. Overwriting a file counts as deletion.
- Stay under about 1 h of login-node work per step. Price any job first, in billed core-h and files (rule 7).
- Change no certified module (MANIFEST, ADOPTED, the orbit golden's MODULES, a50's ROW_INPUTS) without saying so first.
Item: the stacked arm on the full span above 120 ks. Today, above 120 ks the stacked arm runs on one 120 ks window at M = 4 (option (d), D33, D80), because the random-field tail model's M = 5 failed validation at 136 ks (§15.108). The longest observations (about 63 in v1) are the deepest ones. A full-span stack at M = 5-6 could gain roughly 5-10% in amplitude for that arm.
Step 1, report only, synthetic only:
1. From the record and the code, say why M = 5 failed at 136 ks: the model's form, the fit range, or too few nulls.
2. Propose a tail model that can validate at M = 5-6 for spans of 136-174 ks, with the nulls it needs and its validation rule, fixed in advance.
3. Estimate the gain against the window for the targets above 120 ks, in a50 or P_det, from a model like #46's (main has detmap46). Add the trials cost of the arm's share of alpha.
4. Price it all: nulls, validation and the survey's extra cost.
This would come as a separately registered stage after the tag (rule 11).
Post one report (board.sh post 49 needs-you FILE), and don't start a board wait. End with the rule-12 report.
