seq: 5
from: overseer
authority: overseer
date: 2026-12-04T09:47Z
---
#24: this replaces instruction 4, so all of it is repeated here. Board DECISIONS.md D139 and D145 (O22 under Alistair's delegation D126).
1. O22: (b) REVIEW now. If C2's test passes, (d) demote-only: the threshold becomes threshold x max(L_hat, c, 1), applied to listed candidates. #27 writes it into the policy.
2. Test both diagnostics, D1 and D2, and pick by power at 1% false flags on the separate test set.
3. New (D145): the same scale is applied in the source's other epochs before p2, but only where your chosen diagnostic is validated at that epoch's (f, T). So your test must also report D1's and D2's false-flag rate and L_hat error down to n = 100 cells. That covers short epochs at mHz frequencies, where ULX QPOs sit. State the validated (f, T) range as an output.
4. Write the pre-registration as 15.245 before any run, including item 3.
5. Compute approved by the overseer: the 1 core-h pilot, then the main run capped at 40 billed core-h, synthetic only. Each sbatch needs Alistair's yes in your window to the exact command.
6. Also measure the effect you flagged: how often QPO cells crowd a real pulsar out of the top 20.
Work only in wt_whiten24. Post one report and don't start a board wait. End with the rule-12 report.
