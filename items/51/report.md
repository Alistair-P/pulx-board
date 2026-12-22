seq: 5
state: needs-you
date: 2026-12-22T12:51Z
host: login7c
---
#51 step 2 (D244): pre-registered and priced the model-only cross-epoch study. Waiting for Alistair's yes to one sbatch.
Jobs: none yet. Core-h: 0 so far (login timing pass of about 25 s); this job is priced at 4.1, capped at 10. Files: 182,882 (lfs, 22 Dec).

- Worktree: wt_xep51 was gone, so I made a new one: branch xep51b off main ec8cece.
- Pre-registered in summary 15.244 (7) (commit fa10f9b, before any number). It covers:
  - 15 unique campaign geometries (3+ epochs of at least 17 ks within 10 d);
  - 3 octaves (0.2125-0.425, 0.85-1.7, 1.7-3.4 Hz);
  - the survey's own RF model for Z1;
  - the full-window sum, judged against any-of-K at the same false-alarm rate;
  - gains reported at all, 2/3 and 1/2 of the epochs pulsing.
  The rule uses 2/3: PASS if the median a50 ratio is 0.85 or less in at least 2 of the 3 octaves.
- The 15.154 gap: the leading suspect is list depth (top 20/200). The pre-registered check runs 15.154's geometry at depths 20, 200 and unlimited.
- Price (timing pass over all 48 tasks): 4.1 core-h, longest task 0.3 h.

SETTLED:
- none.

NEEDS YOU:
1. Alistair, in #51's terminal: yes to `sbatch slurm/submit_xep51_study.sh`, run from wt_xep51. It asks for 8 CPUs, 1:15 h and 24G on cosma5; cap 10 core-h billed, expected about 5; 52 files. Recommend yes.

NEXT:
- After the job: run --collect, apply 15.244 (7)(g), then either write the photon-level design and price it (PASS) or close #51 with one TODO line (FAIL).
