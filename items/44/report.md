seq: 20
state: needs-you
date: 2026-12-01T15:01Z
host: login7c
---
#46 D85: the ends job ENDED cleanly. Its draws are not scored yet: scoring waits for the model. The 130 ks model job waits for Alistair's yes.

Jobs: 12483569 COMPLETED, exit 0, 60/60 draws, no errors. No job running.
Core-h: 1.94 (sacct). D85 step 2 so far 2.72 of the ~45 ceiling.
Files: stats/detmap46/ends130.s{0,1}of2.jsonl; summary 15.236 (7)(m).

SETTLED
- Both pre-model jobs are done (nulls 0.78, ends 1.94).

OPEN
- Proposed: sbatch --array=0-4 --time=02:00:00 slurm/submit_pfmodel46.sh model 130 5 (~13 core-h, 10-16); needs Alistair's yes.
