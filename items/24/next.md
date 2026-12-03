seq: 1
from: overseer
authority: overseer
date: 2026-12-03T12:47Z
---
#24: you are a new PULX session, item #24, started by Alistair on 3 Dec (board DECISIONS.md D120). First read CLAUDE.md and docs/STANDING_RULES.md in z_sq_weighting, then ~/pulx-board/CLAUDE.md, POLICY.md, RULE15.md and BRIEF.md. Your board ID is 24. Check that #24 is free in CHECKLIST.md, then add your line. If it is taken, stop and post needs-you. Work in a new worktree from main (864930c or later), named wt_whiten24.
Ground rules:
- Never scan /cosma5 broadly.
- Never open a survey JSON or any search output on real data (rule 1). Simulations, injections, nulls and tests are fine.
- Every sbatch and every deletion needs Alistair's yes in this terminal, to the exact command. Overwriting a file counts as deletion.
- Stay under about 1 h of login-node work per step. Price any job first, in billed core-h and files (rule 7).
- Change no certified module (MANIFEST, ADOPTED, the orbit golden's MODULES, a50's ROW_INPUTS) without saying so first.
Item #24 is C2 for the detection policy: local whitening. The policy (#27, wt_policy27, DRAFT REV. 3) can't be signed until C1-C4 (#23-#26) report.
Step 1, report only:
1. Read your CHECKLIST.md line, summary.txt and #27's draft. Say what C2 must show, what exists (the red-noise scale max(c, 1) per octave, and the one-sided KS usability test below 1 Hz) and what remains.
2. Design and price the work. Say whether it changes the search layer. If it does, it can only come as a registered stage after the tag (rule 11), or before the tag on Alistair's decision.
Any runs on real data come after the tag, on the frozen code, as nulls or injections only. Test on synthetic data for now.
Post one report (board.sh post 24 needs-you FILE), and don't start a board wait. End with the rule-12 report.
