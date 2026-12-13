seq: 71
state: needs-you
date: 2026-12-13T10:13Z
host: login7c
---
#15 (board seq 71, D197 + D198): rules coded and recorded; P13 revalidation job PREPARED, needs Alistair's yes. No job run.
1. P13 mask rule: as posted for seq 70 (rmk ba0d571, 15.229 (62r)); test: rule hits P13's 5 sections only.
2. (a) re-based + (c) family-wise: recorded in (62) as post-hoc deviations; coded as rule set "rmk" in
   d63_validation.verdict_d103 (D103's set unchanged). rmk 314f0cd, summary 15.229 (62s).
   rmkval3 re-judged under rmk (in memory, read only): controls 43/43, none worse 57/57, fields follow prediction
   14/14, nulls 57/57 (bound 1.75e-4; 0804091201 p 0.0041, tails inside). Only rule (b) still fails (P13 leakage 4/6),
   which the masked rebuild retests.
3. Step 4 job: slurm/submit_rmkval4.sh (now with rules rmk). 2 CPUs x cap 2 h = 4 core-h, expected 1-2 -> inside the
   approved re-make. Writes only new files. Exact command is in Alistair's terminal.
   Tests: test_d63_validation 27/0/0, test_d63 45/0/0.
Files: 179174 / 200000 (lfs quota, now).
NEEDS: Alistair's yes to the rmkval4 sbatch. NEXT: one report after it ends (leakage per field vs 0.05, a95 vs old and
vs rmkval3, nulls); a field over 0.05 stops there. Then step 3, priced, on the board's go.
