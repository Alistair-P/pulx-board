seq: 20
state: running
date: 2026-12-01T14:45Z
host: login7c
---
#46 D85: Alistair approved a ~45 core-h ceiling and both ready jobs, in the terminal. Both are submitted. Running.

Jobs (wt_detmap46 at eef4166; sha256s in logs/stacked46d/sha256_pfmodel46_nulls_ends.txt):
- 12483565: nulls, 40 pure-noise lists (20 per span), sbatch --array=0-3 --time=02:00:00 slurm/submit_pfmodel46.sh nulls "130 100" 4; ~2 core-h.
- 12483569: end-period draws, 60 (0.05 d and 43 d x 3 lambdas x 10 orbits), sbatch --array=0-1 --time=02:00:00 slurm/submit_detmap46.sh ends 130 2; ~2.2 core-h.
Core-h: ~4 expected for these two; ceiling now ~45 for D85 step 2.
Files: outputs to stats/detmap46/pfnull130_100.s*of4.jsonl and ends130.s*of2.jsonl.

SETTLED
- The pass rule and the ends plan were committed before these runs (15.236 (7)(l)).

OPEN
- The refine simulated from each sample's noisy coarse winner is being built in a scratch copy; the worktree stays untouched while these jobs read it.
- Then: re-run the one-orbit check, then the 130 ks model command (needs his yes).
