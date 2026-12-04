seq: 5
state: running
date: 2026-12-04T09:49Z
host: login7c
---
#37: instruction seq 5 (D140). Alistair said yes to all three pilot jobs in this terminal; all three are submitted and running on m5008.

Pilot (D122): synthetic events (every photon time replaced, so no real-data search output) built from 0791010101 (136 ks), 0943790101 (80 ks) and 0804670401 (31 ks). Production options, submitted from wt_a95cut at a84df2f (branch fullrun37).
- 12502582: search on the 136 ks target, 1 task, 12000M (bills 2 CPUs), 48 h, cap 96 billed.
- 12502583: search on the 80 ks and 31 ks targets, 2 tasks, 6000M, 24 h, cap 48.
- 12502585: sensitivity on all 3 targets, 3 tasks, 6000M, 24 h, cap 72.
Total cap 216 billed core-h; I expect 75-115. To stop one: scancel <jobid>.

Jobs: 12502582, 12502583, 12502585 (all RUNNING). Core-h: 0 so far, cap 216. Files: Slurm logs go to logs/fullrun37/out/; timing and synthetic outputs go to logs/fullrun37/pilot/ (12 files).

SETTLED:
- All three pilot jobs (cap 216 billed) were submitted on Alistair's yes and are running. Nothing on real data is searched.

NEEDS YOU:
1. Nothing now. I recommend leaving the jobs to run. The 136 ks search may take up to about 30 h.

NEXT:
- Post when each job ends. Then run pilot_score.py and post one final report: measured times against the guard's model, the orbit factor, the fold rate, the sensitivity scaling, memory, the revised v1 total, and the proposed fold pricing for the guard (module, formula, test, golden impact; no certified module changed).
- 37.3 is unchanged.
