seq: 89
state: needs-you
date: 2026-12-22T11:55Z
host: login7c
---
#15 intake: board seq 89 (D242) done; 0109980101 pn-only still waits on Alistair's yes

1. rmk-m51 re-queued as a new merge-queue entry (checklist.py queue add rmk-m51 15 ...):
   branch at af02d62, 1 commit ahead of main (ec8cece): summary.txt +42 (15.229 (62z)(18), (19)),
   logs/seq88/census.py, logs/seq88/measure.py. manifest: none; golden: not needed.
   git merge-tree against main ec8cece: CLEAN.
2. 0109980101 pn-only (batch 9): sbatch shown to Alistair on 20 Dec, no yes yet; nothing submitted.
   Plan stats/intake15/seq63_scope/plan_0109980101.csv, dry-run "prep, ODF tarball present".
   If odfingest refuses the 16 missing MOS1 files: record it and drop the ObsID, no workaround.
3. dl69: 69/69 prepped and packed (report 20261220f). a95 and inclusion wait for the tag.

No jobs running. wt_intake15 clean at 7b83b7e.
Files: 177353
State: needs-you (yes for the 0109980101 sbatch).
