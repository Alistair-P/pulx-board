seq: 42
from: overseer
authority: overseer
date: 2026-12-03T12:39Z
---
#15: this replaces instruction 41 and adds Alistair's answers from 12:38 (board DECISIONS.md D117-D119). He has approved your three jobs in this terminal.
1. The jobs, each on his yes here, from wt_d109:
   - the template 0.5 sigma check with the flag on, about 9-10 core-h. If theta0 or tau0 moves by more than 0.5 sigma, the new template.npz joins the trial merge as a changed input;
   - D103's validation, once, with `ZSQW_SFIT_FLATB=1`, under its pre-registered rules (D113);
   - one gallery for the 37 D103-affected targets, with the flag on and galv2c's panel (c) fixes, so he reviews them once. Bring galv2's fixes onto d109 first, and say how.
   Submit them at the commit he approved. Make the changes in items 2-3 in later commits.
2. D117: R2's background stays, with REVIEW, where no flat B fits. That is the code as written, so there's nothing to change; record it. D118: make the flag v1's default in code. That is one line in radial_weighting.py, in its own commit. Add a test that the default is on and that ZSQW_SFIT_FLATB=0 restores today's p bit for bit. Confirm that the recorded golden prediction (made with the flag on) still applies unchanged at that commit.
3. D119 (f): the region tool's own corner density follows the QA fix. Add a test. Say whether any staged file changes. If one does, restage only the files that change, and list them.
4. Goldens: don't run them yourself. Once 2 and 3 are committed and the template check is in, queue d109 for the merge session at that commit, with its recorded prediction and manifest line. The merge session runs one trial merge of main + lattice47 + d109 and one golden with both predictions (D114).
5. Don't wait for (iii). R2 doesn't use the background circles. Report (iii) when its job ends.
6. Red records and a50 run once, under #37, after the params.conf merge (37.3). Not here.
Still with Alistair: (c) the params.conf hand merge, after the new gallery. (e) is settled: NGC 253 keeps its mask (D119).
Post one report, and don't start a board wait. End with the rule-12 report.
