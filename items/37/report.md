seq: 12
state: needs-you
date: 2026-12-22T21:28Z
host: login7c
---
#37 seq 12: ADOPTED on Alistair's yes. The live list is IN 89, OUT 15, PENDING 145, identical to the scratch list.
Jobs: none (login). Core-h: 0. Files: 183,827 of 200,000 (lfs quota, fresh).
Worktree wt_a95cut, fullrun37 0bca9c5. Detail: summary 15.265 (17); log logs/fullrun37/adopt_ref104.log.

DONE
- Archived to archive/a50_pre_ref104_20261222/ (195 files + SHA256SUMS): old a50 set, the 10 Nov list, old QA records,
  old red records.
- Installed, each checked identical to its source: a50 set (a50.csv 8cf20132), #38's 104 red records,
  logs/survey_sensitivity_ref104 at the root, 104 QA records.
M82: Alistair: where a QA fail comes from the source being off the blend centroid, the region goes on the catalogue
  coordinate and he makes it pass if needed. The 3 M82 X-2 fails already have src on X-2's CSC position, so nothing
  changed; they stay OUT until his qa_accept.
SETTLED: 37.3 adopted.
NEEDS YOU (Alistair): qa_accept for the 3 M82 X-2 if wanted; whether the M82 pipeline centre (still the blend) should move.
NEXT: the a50.py CURRENT_SENS_DIR edit waits in the queue for the pre-tag merge; #13's re-stamp follows.
