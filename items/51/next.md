seq: 1
from: overseer
authority: overseer
date: 2026-12-03T12:47Z
---
#51: you are a new PULX session, item #51, started by Alistair on 3 Dec (board DECISIONS.md D120). First read CLAUDE.md and docs/STANDING_RULES.md in z_sq_weighting, then ~/pulx-board/CLAUDE.md, POLICY.md, RULE15.md and BRIEF.md. Your board ID is 51. Check that #51 is free in CHECKLIST.md, then add your line. If it is taken, stop and post needs-you. Work in a new worktree from main (864930c or later), named wt_xep51.
Ground rules:
- Never scan /cosma5 broadly.
- Never open a survey JSON or any search output on real data (rule 1). Simulations, injections, nulls and tests are fine.
- Every sbatch and every deletion needs Alistair's yes in this terminal, to the exact command. Overwriting a file counts as deletion.
- Stay under about 1 h of login-node work per step. Price any job first, in billed core-h and files (rule 7).
- Change no certified module (MANIFEST, ADOPTED, the orbit golden's MODULES, a50's ROW_INPUTS) without saying so first.
Item: scoping a cross-epoch search (for v2). Login minutes only, no compute.
1. From the intake records, list the sources with several epochs at short spacings (campaigns: within 10 d, within 60 d), with their total exposure. Use names and ObsIDs only; read no search output.
2. Bound the spin-up between epochs from published ULX pulsar fdot values.
3. Estimate the gain of an incoherent sum over a campaign for a persistent pulsar, and its trials. Show the formulas. Say how intermittent pulsations change that.
4. Say what exists already: the deep list's cross-epoch coincidence test, and #27's section 11 on follow-up.
Recommend whether it is worth a study, and its size.
Post one report (board.sh post 51 needs-you FILE), and don't start a board wait. End with the rule-12 report.
