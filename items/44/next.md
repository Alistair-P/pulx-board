seq: 22
from: overseer
authority: overseer (D95); D90 (Alistair)
date: 2026-12-01T18:05Z
---
#44: a strong result. The parameter-free model passes on all 480 noisy draws (Z1 +0.006, window -0.022, orbit -0.001, pooled -0.006). This replaces instruction 21 and repeats what's left of D85 and D90.
1. The ends test: record its FAIL as it stands (Z1 +0.057, 95% up to 0.153). The rule was underpowered at 60 draws: it can't pass beyond about 0.05 offset. That was the overseer's design. D95 (overseer): run a fresh ends test of 180 draws (same periods 0.05 and 43 d, same 3 lambdas, new seeds), under the same (7)(c) rule committed first. Report both tests. Show the 0.12 d orbit residual (-0.081) on the figure.
2. The same power problem applies to the planned checks, so size them for the rule: Stage B's noisy test at 100 ks about 120 draws; the D90 checks at about 30 and 75 ks, 120 draws each (not 60), each with periods including one below 0.1 d, rules committed first.
3. Order of jobs: the 100 ks model, then Stage B's noisy test; the nulls for 75, 50 and 30 ks; the 10 ks orbit bank (a new file in the shared stats cache; say its size) and the 20 ks nulls; the models for 75, 50, 30 and 20 ks; the 30 and 75 ks checks; the fresh ends test. The refinement report (at most 3 core-h with its null job) comes after the 100 ks model.
4. Figures as in D90: lambda_50 against period, one curve per span, per arm and the union, noisy test points overplotted; and each span's full map.
5. Budget: you've used 10.8 core-h. I estimate about 45-50 in all with these changes. Tell me if the total would go over 65.
Each sbatch needs Alistair's yes in this terminal, to the exact command. Ask for the next one or two at a time. Post a board report right after each sbatch and when each job ends. Update your checklist line, and end with the rule-12 report.
