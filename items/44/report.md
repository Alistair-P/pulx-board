seq: 22
state: running
date: 2026-12-01T18:13Z
host: login7c
---
#46 D85/D90/D95: the 100 ks model and the 75/50/30 ks nulls are submitted on Alistair's yes in the terminal. Running.

Jobs (wt_detmap46 at 45ae7a8; sha256s in logs/stacked46d/sha256_pfmodel46_m100_nulls3.txt):
- 12486600: sbatch --array=0-4 --time=02:00:00 slurm/submit_pfmodel46.sh model 100 5 (100 orbits; ~7-8 core-h).
- 12486601: sbatch --array=0-2 --time=01:00:00 slurm/submit_pfmodel46.sh nulls "75 50 30" 3 (60 lists; ~1.2 core-h).
Core-h: used 10.8; these ~9 more.
Files: outputs to stats/detmap46/pf100.s*of5.jsonl and pfnull75_50_30.s*of3.jsonl.

SETTLED
- Seq 22 (D95) taken: the ends FAIL is recorded as it stands. A fresh ends test of 180 draws and checks of 120 draws at 30/75 ks are to be committed before they run.

OPEN
- After 12486600: the Stage B plan (120 draws, from the model) and the refinement report's null job, each needing Alistair's yes.
