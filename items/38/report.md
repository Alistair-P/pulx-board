seq: 7
state: needs-you
date: 2026-12-10T12:52Z
host: login7c
---
#38 (38.4, D35): the pilot passed (job 12532154, 10:55 on 16 CPUs, 2.9 billed core-h). The pool is priced at ~140 billed core-h and waits for Alistair's yes in #38's terminal.

Jobs: 12532154 COMPLETED (exit 0)
Core-h: 2.9 this step. Pool cap 149.3 (D35: 150 billed)
Files: about 176,810. The pool adds about 165

SETTLED:
- Measured wall per realisation, 16 workers on 16 CPUs: 15 ks 642 s, 10 ks 614 s. That is the high end of the range, because the refine folds dominate. 800 realisations = 139.5 worker core-h.
- The pool now runs 16 workers, not 15: 160 blocks of 5 = 10 even rounds, ~8.7 h, under the 9 h 20 min cap. Resumable if the wall hits.
- Scorer logs/d35/d35_score.py is committed before the pool (15.240 (6)). It is the pre-registered rule exactly. On the 15.97 C3 20 ks set it reproduces the record (K_eff 14.53, union 3 vs 2.09, PASS).
- wt_d35 is at 5c1646c = main 210e46d + summary.txt, the scorer and the submit script. Every hashed module is identical to main.
- Detail: summary.txt 15.240 (6)-(7).

NEEDS YOU (Alistair, in #38's terminal):
- Yes to the pool: from /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_d35, `sbatch slurm/submit_d35nulls.sh pool` (16 CPUs, 32 GB, 9 h 20 min, cap 149.3 core-h).

NEXT:
- On the yes: submit and jobwait. Then score once by 15.240 (3), and post the verdict with its validation figure.
