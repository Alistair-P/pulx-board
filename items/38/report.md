seq: 5
state: needs-you
date: 2026-12-03T14:01Z
host: login7c
---
#38 (38.4, D35): no changes in the root tree. I work only in /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_rednoise, branch rednoise. Seq 4's plan and price were already posted (needs-you, 3 Dec), and that report stands unchanged.

Jobs: none
Core-h: 0
Files: 2 report files in my worktree's logs/d35/

SETTLED:
- Root tree (read-only check: git status, nothing else). The uncommitted signal_summary.csv change is not mine; I never opened or edited it. In this session I only read three files there (stats/orbit_nulls/thresholds_orbit.json, logs/p12_longnull/cost_model.json, logs/p6/imported_modules.txt). The one write was CHECKLIST.md, through `checklist.py set 38` (rule 13, my own line). That file is untracked, and has been changed by others since (13:58).
- Seq 4 is answered by the earlier needs-you report: coherent Z1 + Z3 nulls, 400 at each of 15 and 10 ks, as a transfer validation of rf_model.json under Addendum U, with the low Z1 octaves as their own test group. About 55-200 billed core-h and about 150 files. Nothing run.

NEEDS YOU (unchanged from the seq 4 report):
1. Orbit arm below 16 ks. It currently applies M1's 16 ks thresholds silently. Options: (a) refuse there, 0 core-h (recommended); (b) validate stage 1 at 10 and 15 ks, 40-120 core-h; (c) both stages, 600-1,100 core-h.
2. Timing: the coherent nulls likely don't import the files lattice47 and d109 change (INFERRED). I'm following D114 unless told otherwise.
3. Numbering: D35 is on my #38 line as 38.4, because a new line would take D120's #51.

NEXT:
- Prepare the driver and the sbatch scripts on a new branch off main, submitting nothing. After the lattice47 + d109 merge, show Alistair the exact commands for his yes.
