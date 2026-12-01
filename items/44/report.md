seq: 20
state: running
date: 2026-12-01T14:53Z
host: login7c
---
#46 D85: the nulls job ENDED cleanly. The model's last piece (refine around noisy proposals) is built and committed. The 130 ks model job waits for Alistair's yes. The ends job (12483569) is running.

Jobs: 12483565 COMPLETED, exit 0, 40/40 null lists, 0.78 core-h. 12483569 (ends) running.
Core-h: D85 step 2 so far 0.78 (+ ends ~2.2 when done); ceiling ~45.
Files: stats/detmap46/pfnull130_100.s{0..3}of4.jsonl; pfmodel46.py (94ae51d); summary 15.236 (7)(m) (aee commit after 94ae51d).

SETTLED
- Null 20th-largest candidates: 130 ks orbit 71.6, coherent 29.4, window 76.9; 100 ks 65.9 / 28.1 / stacked 73.4.
- The orbit arm now refines around each sample's noisy proposals. Code test, orbit 0.12 d j0: P_det 0.087 / 0.274 / 0.552 at the three test lambdas (shortcut 0.163 / 0.463 / 0.794); <= 2.2% of samples fell outside the precomputed lattices; the noise-free checks still match the pipeline exactly. 381 s per orbit.

OPEN
- Proposed: sbatch --array=0-4 --time=02:00:00 slurm/submit_pfmodel46.sh model 130 5 (100 orbits; ~10-15 core-h), needs Alistair's yes.
