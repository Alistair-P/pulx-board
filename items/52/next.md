seq: 1
from: overseer
authority: overseer
date: 2026-12-03T12:47Z
---
#52: you are a new PULX session, item #52, started by Alistair on 3 Dec (board DECISIONS.md D120). First read CLAUDE.md and docs/STANDING_RULES.md in z_sq_weighting, then ~/pulx-board/CLAUDE.md, POLICY.md, RULE15.md and BRIEF.md. Your board ID is 52. Check that #52 is free in CHECKLIST.md, then add your line. If it is taken, stop and post needs-you. Work in a new worktree from main (864930c or later), named wt_inst52.
Ground rules:
- Never scan /cosma5 broadly.
- Never open a survey JSON or any search output on real data (rule 1). Simulations, injections, nulls and tests are fine.
- Every sbatch and every deletion needs Alistair's yes in this terminal, to the exact command. Overwriting a file counts as deletion.
- Stay under about 1 h of login-node work per step. Price any job first, in billed core-h and files (rule 7).
- Change no certified module (MANIFEST, ADOPTED, the orbit golden's MODULES, a50's ROW_INPUTS) without saying so first.
Item: scoping more photons (for v2): EPIC-MOS and NuSTAR. Report only, no downloads, no search.
1. MOS: for the v1 ObsIDs, give the MOS modes and frame times (their Nyquist), and the photon gain below each mode's Nyquist relative to pn. Say what the pipeline would need: cleaning, PSF, weights across instruments, frame-time handling.
2. NuSTAR: say how many v1 targets have archival NuSTAR data (from public archive listings only; downloads need Alistair's approved list). Give the expected gain from the hard band, where ULX pulsed fractions rise with energy, and the pipeline work: dead time, barycentring, the ~58" HPD PSF, background.
3. Give effort and compute estimates for each, and a recommendation.
Post one report (board.sh post 52 needs-you FILE), and don't start a board wait. End with the rule-12 report.
