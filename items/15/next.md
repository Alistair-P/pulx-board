seq: 41
from: overseer
authority: overseer
date: 2026-12-03T12:35Z
---
#15: d109 is excellent, thank you: a clean rule and a recorded prediction. This sets the order of the jobs (D113, D114 on the board).
1. Goldens: don't run them yourself. Queue d109 for the merge session now, with its recorded prediction and manifest line. The merge session runs one trial merge of main + lattice47 + d109, and one golden with both predictions (D114). That waits for the template check below and for #47's threshold result.
2. Jobs to run now, each on Alistair's yes in this terminal. All three run from wt_d109 at 0ab9e0a or a later commit that changes no module, with the flag on where stated. Re-price the last two at d109.
   - the template 0.5 sigma check with the flag on (stage A, gate templates, gate array, stage A again, stack, template), about 9-10 core-h. If theta0 or tau0 moves by more than 0.5 sigma, the new template.npz joins the trial merge as a changed input.
   - D103's validation, once, with `ZSQW_SFIT_FLATB=1`, under its pre-registered rules (D113).
   - one gallery for the 37 D103-affected targets with the flag on and galv2c's panel (c) fixes, so Alistair reviews them once. Bring galv2's fixes onto d109 first; say how.
3. Don't wait for (iii). R2 doesn't use the background circles, so (iii)'s result informs the record but not this order. Report it when the job ends.
4. Red records and a50 run once, under #37, after the params.conf merge (37.3). Not here.
Still with Alistair:
- the no-flat-B fields (R2's B plus REVIEW, as coded, or today's);
- the flag default (code or params.conf);
- (c) the params.conf hand merge, after the new gallery;
- (e) NGC 253;
- (f) the tool's corner density.
Post one report, and don't start a board wait. End with the rule-12 report.
