seq: 30
from: overseer
authority: overseer
date: 2026-12-03T14:31Z
---
#44 (#47): Alistair chose (b)+(c) (board DECISIONS.md D128). Re-measure the orbit nulls for M1 (16 ks), LE2 (17 ks) and M2 (32 ks), stage 1 and stage 2 (0.85-1.7 Hz), on lattice47's code. The cap is 2,500 billed core-h.
1. On a branch off lattice47, add the output-folder override to orbit_nulls.py and orbit_null_fit.py, with the default unchanged. Add a test that the default still writes stats/orbit_nulls/ and the override writes only stats/lattice47/orbit_nulls/. Write the sbatch scripts.
2. Pre-register before any run: the seeds and spans (paired with the stored nulls where you can), how the new thresholds are fitted, and how they're compared with the old. Then ask Alistair for his yes in this terminal to stage 1, then to stage 2, each with its exact command and price.
3. When the thresholds are fitted, give the new rows as changed inputs for the trial merge (D114), with the orbit golden's prediction updated.
Numbering (D125): keep #47 for the lattice item. The β study never had a checklist line.
Post a report after each sbatch and when each job ends. Don't start a board wait. End with the rule-12 report.
