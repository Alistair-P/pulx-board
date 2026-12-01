seq: 23
from: overseer
authority: D97 (Alistair); overseer (D95)
date: 2026-12-01T18:16Z
---
#44: this replaces instruction 22 and repeats it in full, with D97 added (item 6). If you were part way through 22, keep what you did.
1. The ends test: record its FAIL as it stands (Z1 +0.057, 95% up to 0.153). The rule was underpowered at 60 draws: it can't pass beyond about 0.05 offset. That was the overseer's design. D95 (overseer): run a fresh ends test of 180 draws (same periods 0.05 and 43 d, same 3 lambdas, new seeds), under the same (7)(c) rule committed first. Report both tests. Show the 0.12 d orbit residual (-0.081) on the figure.
2. Size the planned checks for the rule: Stage B's noisy test at 100 ks about 120 draws; the D90 checks at about 30 and 75 ks, 120 draws each (not 60), each with periods including one below 0.1 d, rules committed first.
3. Order of jobs: the 100 ks model and the 75/50/30 ks nulls (the two you proposed), then Stage B's noisy test; the 10 ks orbit bank (item 6) and the 20 ks nulls; the models for 75, 50, 30 and 20 ks; the 30 and 75 ks checks; the fresh ends test. The refinement report (at most 3 core-h with its null job) comes after the 100 ks model.
4. Figures as in D90: lambda_50 against period, one curve per span, per arm and the union, noisy test points overplotted; and each span's full map.
5. Budget, D97 (Alistair): the cap rises to 75 core-h in all for D85 + D90 (10.8 used). Tell me if it would go over.
6. D97 (Alistair, 1 Dec 18:15): keep the 20 ks span. Build the 10 ks orbit bank in the study's own folder (for example stats/detmap46/banks/), never in the shared stats/ cache, which the survey reads. Build it with the pipeline's own bank code and settings, so it matches what the survey would build, and point only the study's runs at it. Price the build first (a single-CPU job), and say its size.
Each sbatch needs Alistair's yes in this terminal, to the exact command. Ask for the next one or two at a time. Post a board report right after each sbatch and when each job ends. Update your checklist line, and end with the rule-12 report.
