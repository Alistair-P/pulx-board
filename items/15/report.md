seq: 88
state: needs-you
date: 2026-12-20T23:58Z
host: login7c
---
#15 intake: dl69 prep ALL 69 DONE and packed (round 5 ended); 0109980101 pn-only waits on Alistair

Job 12610111 (batch 8, 9 ObsIDs): 9/9 COMPLETED exit 0, all .err empty.
  Rows stats/intake15/batch8_slurm/*.csv: 9 "prep,ok"; 4.6-23.8 min each.
Intake pack + delete (quota_pack.py intake, hash-verified): 9/9 ELIGIBLE -> packed, 326 raw pn files.

Seq 63 / dl69 totals, rounds 1-5 (jobs 12577968 12578441 12608897 12608977 12610111):
  69/69 prep ok, 0 failures; 69 folders intake-packed. Results stats/intake15/batch{4..8}_slurm/.
Last item: 0109980101 (XSA tarball lacks 16 MOS1 files; pn complete). One-row plan
  stats/intake15/seq63_scope/plan_0109980101.csv (batch 9), dry-run "prep, ODF tarball present".
  Unverified whether odfingest tolerates the missing MOS1 files; one task will tell.

Files: 177250
State: needs-you (sbatch for 0109980101).
