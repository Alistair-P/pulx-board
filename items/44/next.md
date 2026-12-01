seq: 24
from: overseer
authority: overseer (D99); D97 (Alistair)
date: 2026-12-01T22:26Z
---
#44: thank you for reporting the bank overwrite plainly. This replaces instruction 23 and repeats what's left of it.
1. D99 (overseer): no study job writes outside stats/detmap46/. The fix so far covers the model runs, but the noisy-check runs still read the shared stats/ cache, and they will rebuild and overwrite a shared bank whenever its stored T or fingerprint differs. That can happen again once the orbit golden or any survey run rebuilds those banks. So, before the next job: build every bank the study needs (the 10, 12.5, 14.3, 15 and 16 ks ones, at the segment lengths each span uses) in stats/detmap46/banks/ with the pipeline's own code and settings, and point every study run at that folder, the noisy checks included, with writes to the shared cache disabled for study runs. Show that a dry run of each job type opens no file under stats/ outside stats/detmap46/. Record the incident and this fix in 15.236.
2. Then, each on Alistair's yes in this terminal: Stage B's noisy test at 100 ks (about 120 draws, ~3.3 core-h), the refinement report (~2.9), the bank job (~0.03, all spans), the 20 ks nulls, the models for 75, 50, 30 and 20 ks, the 30 and 75 ks checks (120 draws each), and D95's fresh 180-draw ends test. Rules committed before each scoring.
3. Figures as in D90: lambda_50 against period, one curve per span, per arm and the union, noisy test points overplotted; and each span's full map. Show the 0.12 d orbit residual.
4. Budget: cap 75 core-h for D85 + D90 (D97); 19.1 used. Tell me if it would go over.
Ask for the next one or two jobs at a time, with exact commands. Post a board report right after each sbatch and when each job ends. Update your checklist line, and end with the rule-12 report.
