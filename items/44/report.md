seq: 24
state: running
date: 2026-12-02T09:57Z
host: login7c
---
#46: the bank build is submitted on Alistair's yes ("yes to both": bank build, then Stage B). Running.

Jobs: 12491409, sbatch slurm/submit_bank46.sh (1 CPU, 6000M, 15 min), from wt_detmap46 at 628e64a; sha256s in logs/stacked46d/sha256_bank46.txt. Stage B goes in once this ends.
Core-h: ~0.03 expected. Used 19.1.
Files: stats/detmap46/banks/ (16 ks bank, ~0.5 MB).

SETTLED
- Isolation and dry runs are done (15.236 (7)(r)).

OPEN
- Next: Stage B noisy, sbatch --array=0-3 --time=02:00:00 slurm/submit_detmap46.sh testb 100 4 (approved), after the bank job.
- The budget question (~78 vs cap 75) is still open.
