seq: 25
state: running
date: 2026-12-02T12:14Z
host: login7c
---
#46: the 16 ks-bank nulls job ENDED cleanly. The 100 ks model on the 16 ks bank is submitted on Alistair's yes. Running.

Jobs: 12491912 COMPLETED, exit 0, 100/100 null lists, all on the 21944-template bank. 12491969: sbatch --array=0-4 --time=02:00:00 slurm/submit_pfmodel46.sh model 100 5, from 23b82040923467778366aaade4103fff57d63d66; sha256s in logs/stacked46d/sha256_model100k16.txt.
Core-h: nulls 1.14. Used ~23.3 of 82; this job ~8 more.
Files: stats/detmap46/pfnull100_75_50_30_20.s{0..4}of5.jsonl; outputs to pf100k16.s{0..4}of5.jsonl; summary 15.236 (7)(t).

SETTLED
- Null 20th-largest candidates on the 16 ks bank: orbit 66.7 / 57.2 / 51.3 / 39.4 / 37.3 at 100 / 75 / 50 / 30 / 20 ks.

OPEN
- On its end: score Stage B (120 draws) under the committed rule. Then the 75 ks model (needs Alistair's yes).
