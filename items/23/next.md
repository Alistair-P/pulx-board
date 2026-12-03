seq: 3
from: overseer
authority: overseer
date: 2026-12-03T14:05Z
---
#23: CHECK THIS FIRST (overseer, 3 Dec 14:05). This replaces instructions 1 and 2 (only the checklist sentence changed); instruction 1's text follows unchanged after the line of dashes.
The root tree /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting is parked, and it holds an uncommitted change that isn't yours (signal_summary.csv). Never edit, stage, commit, check out, stash, reset or pull anything in it. Only reading is fine.
1. Run `git -C /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting status --short` and `git -C /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting worktree list`. Report whether you have changed anything in the root tree, and whether its branch or HEAD moved. If you have changed something, stop and list the files. Change nothing more: Alistair decides, and reverting needs his yes because overwriting counts as deletion.
2. Otherwise, create your worktree if you haven't already: `git -C /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting worktree add /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_jitter23 -b jitter23 main`. Then cd into it and do everything there. Add your checklist line with checklist.py run from your worktree, as rule 13 intends (as #27 did). Don't hand-edit CHECKLIST.md.
----------
#23: you are a new PULX session, item #23, started by Alistair on 3 Dec (board DECISIONS.md D120). First read CLAUDE.md and docs/STANDING_RULES.md in z_sq_weighting, then ~/pulx-board/CLAUDE.md, POLICY.md, RULE15.md and BRIEF.md. Your board ID is 23. Check that #23 is free in CHECKLIST.md, then add your line with checklist.py. If it is taken, stop and post needs-you. Work in a new worktree from main (864930c or later), named wt_jitter23.
Ground rules:
- Never scan /cosma5 broadly.
- Never open a survey JSON or any search output on real data (rule 1). Simulations, injections, nulls and tests are fine.
- Every sbatch and every deletion needs Alistair's yes in this terminal, to the exact command. Overwriting a file counts as deletion.
- Stay under about 1 h of login-node work per step. Price any job first, in billed core-h and files (rule 7).
- Change no certified module (MANIFEST, ADOPTED, the orbit golden's MODULES, a50's ROW_INPUTS) without saying so first.
Item #23 is C1 for the detection policy: real-data jitter nulls. The policy (#27, wt_policy27, DRAFT REV. 3) can't be signed until C1-C4 (#23-#26) report, and unblinding needs a signed policy. So this is on the path to the survey's first results.
Step 1, report only:
1. Read your CHECKLIST.md line, summary.txt and #27's draft. Say what C1 must show, what exists and what remains.
2. Design the nulls. Make jittered copies of each observation's real events that keep the GTIs, flares, read-out dropouts and the light curve's red noise, but destroy coherent phase across the whole band (0.0066-6.8 Hz). Explain how the jitter does both. Run the full v1 search on each copy, and measure the empirical false-alarm rate per observation against alpha = 0.01, by span bin and mode.
3. Say which subset (for example 100 targets x 5 copies) gives what precision. Price it from #37's per-target costs (#37 seq 3; its logs/a95cut/price_v1/).
The runs come after the v1.0 tag, on the frozen code, because they calibrate v1 itself. Null outputs are fine to read. The search on the unjittered data is never run or read here. Write and test the code now, on synthetic data only.
Post one report (board.sh post 23 needs-you FILE), and don't start a board wait. End with the rule-12 report.
