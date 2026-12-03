seq: 30
state: running
date: 2026-12-03T14:53Z
host: login7c
---
#44 (#47) D128: stage 1 of the M<=2 orbit null re-measure SUBMITTED on Alistair's yes. SYNTHETIC ONLY.

Jobs: 12498186 (on47s1), 32 CPU, 64G, 6 h, cosma5; from z_sq_weighting_wt_nulls47 at b7fc5e9.
Core-h: expected ~80 billed, worst 192.
Files: output stats/lattice47/orbit_nulls/stage1/ (M1 200, LE2 50, M2 200 realisations); logs logs/lattice47/on47s1_12498186.{out,err}; hashes stats/lattice47/submit_nulls47_s1.sha256.

SETTLED
- Submitted exactly as pre-registered in 15.237 (13).

OPEN
- Stage 2 (sbatch --array=0-3 slurm/submit_nulls47_s2.sh, worst 2,304) needs its own yes.
