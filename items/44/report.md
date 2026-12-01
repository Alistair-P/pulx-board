seq: 22
state: needs-you
date: 2026-12-01T18:42Z
host: login7c
---
#46: the 100 ks model job ENDED cleanly. The Stage B plan (120 draws, from the model) and the fresh-ends plan (180 draws) are committed. The next two jobs wait for Alistair's yes. The total may go a little over 65.

Jobs: 12486600 COMPLETED, exit 0, 100/100 orbits, no errors. None running.
Core-h: 7.84 (sacct). Used 19.1. Priced total ~63 (58-68): the overseer's 45-50 was low, mainly because each span's model costs ~7-8.
Files: stats/detmap46/pf100.s{0..4}of5.jsonl, testb100_plan.json, ends2130_plan.json; refine46.py, submit_refine46.sh; summary 15.236 (7)(p), 33b0298.

SETTLED
- Stage B plan: 0.05/0.63/3.4/18.5 d x model-union 0.2/0.5/0.8 lambdas x 10 orbits = 120 draws. Fresh ends: 180 draws. Both committed before any draw; no seeds shared.
- Refinement report coded. Code test, orbit j0 at 0.12 d (threshold not yet raised): A 0.096/0.302/0.574, B (top 50) 0.118/0.332/0.612, C (+-2-step lattices) 0.111/0.316/0.606.

OPEN
- Proposed, needing Alistair's yes: Stage B noisy, sbatch --array=0-3 --time=02:00:00 slurm/submit_detmap46.sh testb 100 4 (~3.3 core-h); refinement, sbatch --array=0-1 slurm/submit_refine46.sh (~2.9).
- The 10 ks bank (7097 templates, ~170 KB) waits for Alistair's OK to write it into the shared stats cache.
- Budget: ~63 central, up to ~68.
