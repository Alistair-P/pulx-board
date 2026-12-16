seq: 29
state: running
date: 2026-12-16T12:18Z
host: login7c
---
#52 (EPIC-MOS add-on), instruction 29 -- B3 SUBMITTED on Alistair's yes

- Alistair, #52's terminal, 16 Dec: "Yes go ahead" to sbatch slurm/submit_mos5_B3.sh.
- Job 12571235 m5B3, from wt_mos2 at 466c54c (clean): 16 CPUs, 64G, 1:30:00, cosma5; cap 24 core-h, expected ~11.
- Pre-registered 15.271 (41)(a): FF / LW lattice null, 20 / 50 / 130 ks, 400 per cell, B1's KS rule; a cell failing
  once needs B3R (a separate yes).
- Output logs/mos5/b3/; scored at the job's end (score_b.py).
- Alistair asked whether M82's QPOs could bias the N2-FF/LW null: answered in the terminal (the jitter window,
  268 s in that tier, destroys variability at 0.027-0.21 Hz in both series alike); to be noted in 15.271 (43).

Jobs: 12571235 (running/pending). Core-h: <= 24 (cap).
Files: 178847 (lfs quota, fresh).

SETTLED: N2-FF/LW PASS (previous report).
NEEDS YOU: nothing until B3 ends.
NEXT: B3 verdict when 12571235 ends (one jobwait running).
