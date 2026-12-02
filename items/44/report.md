seq: 25
state: running
date: 2026-12-02T12:03Z
host: login7c
---
#46: the nulls on the 16 ks bank are submitted on Alistair's yes. Running. The 100 ks model (also approved) follows when they end.

Jobs: 12491912: sbatch --array=0-4 --time=01:00:00 slurm/submit_pfmodel46.sh nulls "100 75 50 30 20" 5 (100 lists), from 23b82040923467778366aaade4103fff57d63d66; sha256s in logs/stacked46d/sha256_nulls16k.txt.
Core-h: ~1.0 expected. Used ~22.2 of 82.
Files: outputs to stats/detmap46/pfnull100_75_50_30_20.s{0..4}of5.jsonl.

SETTLED
- D99 guard is active in this job.

OPEN
- Next (approved): sbatch --array=0-4 --time=02:00:00 slurm/submit_pfmodel46.sh model 100 5, once the nulls end.
