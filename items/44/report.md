seq: 19
state: needs-you
date: 2026-12-01T10:54Z
host: login7c
---
#46 detectability map: option (ii) chosen by Alistair (terminal). Correction built, fitted and committed BEFORE any fresh draw. The fresh-draw job WAITS for Alistair's yes to the exact sbatch.

Jobs: none running. Proposed: sbatch --array=0-3 --time=02:00:00 slurm/submit_detmap46.sh fresh 130 4 (wt_detmap46, 414cabd), 4 x 4 CPUs, 20G, cosma5; ~7.7 core-h (quoted 6-10).
Core-h: 0 this step (login node: K fit and in-sample check, ~1 min, nice 10, 1 thread). Stage A total ~12.3.
Files: logs/stacked46d/detmap46.py (--calib, --fresh, --score --kcorr, --map --kcorr; ORBIT_K frozen); stats/detmap46/orbit_k130.json; summary.txt 15.236 (7)(g); backups archive/*.bak_kcorr_*.

SETTLED
- Correction: orbit P_det = 1 - F_ncx2(thr; nu, rho lam)^K (best of K effective trials). K is fitted per test period by max likelihood on the A2 noisy orbit z: 0.12 d 1.10, 0.63 d 1.05, 3.4 d 1.56, 18.5 d 1.86; linear in log P between the test periods, held at the ends outside them (flagged as extrapolated). A single K (1.33) was rejected: it over-corrects the short periods.
- In-sample orbit offset +0.103 -> +0.027 (not a test).
- Map effect: orbit-arm lambda50 down ~10% at P >= 8 d; union lambda50 moves <= 2%.
- Test rule unchanged from (7)(c), on fresh noise: same plan, new seeds (reps 2-3, no overlap with A2), 240 draws. PASS iff the orbit arm and the pooled count both pass.

OPEN
- Alistair's yes to the exact sbatch above (D59 / cluster policy: his earlier yes came before any command existed).
- After the job: score, redraw fig 179, record. Stage B stays a separate decision.
