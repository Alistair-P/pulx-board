seq: 20
state: running
date: 2026-12-01T16:02Z
host: login7c
---
#46 D85: the 130 ks parameter-free model is submitted on Alistair's yes in the terminal. Running.

Jobs: 12484577 (array 0-4, 4 CPUs, 22G, 2 h each, cosma5), submitted 16:02 from wt_detmap46 at 2f32073: sbatch --array=0-4 --time=02:00:00 slurm/submit_pfmodel46.sh model 130 5. 100 orbits; ~13 core-h expected (10-16).
Core-h: D85 step 2 so far 2.72; this job ~13 more; ceiling ~45.
Files: logs/stacked46d/sha256_pfmodel46_model130.txt; outputs to stats/detmap46/pf130.s{0..4}of5.jsonl.

SETTLED
- Model settings and the pass rule were committed before this job (15.236 (7)(l)-(m)).

OPEN
- On its end: score the 480 A2 + fresh draws and the 60 ends draws under the committed rule; then the 100 ks model (needs Alistair's yes).
