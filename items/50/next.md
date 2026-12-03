seq: 1
from: overseer
authority: overseer
date: 2026-12-03T12:47Z
---
#50: you are a new PULX session, item #50, started by Alistair on 3 Dec (board DECISIONS.md D120). First read CLAUDE.md and docs/STANDING_RULES.md in z_sq_weighting, then ~/pulx-board/CLAUDE.md, POLICY.md, RULE15.md and BRIEF.md. Your board ID is 50. Check that #50 is free in CHECKLIST.md, then add your line. If it is taken, stop and post needs-you. Work in a new worktree from main (864930c or later), named wt_lorb50.
Ground rules:
- Never scan /cosma5 broadly.
- Never open a survey JSON or any search output on real data (rule 1). Simulations, injections, nulls and tests are fine.
- Every sbatch and every deletion needs Alistair's yes in this terminal, to the exact command. Overwriting a file counts as deletion.
- Stay under about 1 h of login-node work per step. Price any job first, in billed core-h and files (rule 7).
- Change no certified module (MANIFEST, ADOPTED, the orbit golden's MODULES, a50's ROW_INPUTS) without saying so first.
Item: a study of a coherent long-period orbit search, synthetic only. All known ULX pulsar orbits are 2-64 d: M82 X-2 is 2.53 d, 22.2 lt-s, 0.73 Hz; M51 ULX-7 is 2.0 d; NGC 5907 ULX1 is 5.3 d. At spans of 80-136 ks, an orbit of P_orb ~1-7 d leaves far more than a quadratic phase. For M82 X-2 at 100 ks, the residual after the best fdot fit is ~20 rad. So the coherent arms lose it, and the stacked arm (30 ks segments, ~0.5 rad residual) keeps it only semi-coherently. Today the long-period part covers this only for spans of 57.5-80 ks, at 0.2125-0.85 Hz.
Step 1, report only:
1. From the code on main (orbit_search, the long-period part, #46's detmap machinery), say what v1 detects in this regime today (P_det or a50 for ULX-pulsar-like orbits) and why.
2. Design the extension: P_orb ~1-7 d, a sin i up to ~30 lt-s, spans 80-136 ks (and 57.5-80 ks above 0.85 Hz), octaves up to 1.7 Hz. Give the lattice, the template count, the cost per target and its threshold (nulls or the random-field model), with its share of alpha.
3. Propose a pre-committed synthetic test, like #46's, of the net gain after trials. Price the test, the full build and the survey's extra cost.
#44 is changing orbit_search.local_lattice now (lattice47, D111), so build on that branch's fix and coordinate through the board. If the extension pays, it comes as a registered stage after the tag (rule 11), unless Alistair decides otherwise.
Post one report (board.sh post 50 needs-you FILE), and don't start a board wait. End with the rule-12 report.
