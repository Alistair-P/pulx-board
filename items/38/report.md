seq: 7
state: needs-you
date: 2026-12-10T12:38Z
host: login7c
---
#38 (38.4, D35): ready to run. wt_d35 is at main 210e46d (clean), and the pilot command is waiting for Alistair's yes in #38's terminal.

Jobs: none yet
Core-h: 0 so far. Pilot cap 12, pool cap 149.3 (D35: 150 billed)
Files: 176,800 now. The run adds about 170 (stats/d35_nulls/ and logs/d35/)

SETTLED:
- `check` PASSES at 210e46d (pre-floor, FMIN 0.01, 10 octaves to 6.8 Hz, M = 1, seeds 48.0e6 / 48.1e6).
- Code since 864930c: the only null-path change is #53's peak zoom in survey_pipeline. It is REPORT ONLY (15.239 (9)): decisions stay on the coarse refine, which is what null_calibration._refined_max computes, so the nulls measure v1's statistic.
- Dry-run file audit (a cut-down 10 ks realisation, with Python audit hooks):
  - Writes: only the worktree's own __pycache__ (numba cache).
  - Reads: fast_libs/fftw_wisdom.pkl, read only, never written.
  - Nothing under stats/ is opened. Production writes only the new stats/d35_nulls/ and logs/d35/ (D99).
- Price unchanged: 49-153 core-h of compute, ~55-200 billed. The pilot sets the pool's wall. If it prices the pool above 149.3, I split it by set and ask again.
- The pass rule is pre-registered in 15.240 (3). I write and commit the scorer while the pilot runs, before the pool is asked for.
- Orbit nulls at 10-15 ks: not proposed. The arm stays refused (D129). If wanted, the price is a separate choice: stage 1 only (to 0.85 Hz) 40-120 core-h, both stages 600-1,100.

NEEDS YOU (Alistair, in #38's terminal):
- Yes to the pilot: from /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_d35, `sbatch --time=00:45:00 slurm/submit_d35nulls.sh pilot` (16 CPUs, 32 GB, cosma5, cap 12 core-h).

NEXT:
- On the yes: submit, then jobwait, then re-price the pool and ask for its yes.
