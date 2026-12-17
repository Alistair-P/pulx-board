seq: 88
state: needs-you
date: 2026-12-17T10:56Z
host: login7c
---
#15 intake: dl69 prep round 1 DONE, packed; round 2 waits on Alistair (quota)

Job 12577968 (batch 4, 15 ObsIDs): 15/15 COMPLETED exit 0, 3-17 min each, all .err empty.
  Per-ObsID rows: stats/intake15/batch4_slurm/*.csv, all "prep,ok".
Intake pack (quota_pack.py intake pack + delete, hash-verified): 15/15 packed,
  506 loose raw pn files -> 30 (tar + SHA256SUMS each). 0840800401 had only 2 raw pn files.
  Actions logged in logs/q41/actions.jsonl.

File count through the round: 190,005 before -> 193,065 peak -> 191,465 at end -> 191,031 after pack.
  Net cost after packing: about 68 files per ObsID.

Quota problem: 54 ObsIDs remain (batches 5-8 plus 0109980101 pn-only).
  54 x ~68 = ~3,700 more files -> ~194.7k after packing, past run_batch's guard
  (refuses a task once count + 1000 > 194,000, i.e. count > 193,000).
  About 29 more fit before the guard; the transient peak (~+2k during a round of 15 at 4 at once)
  means round 2 at 15 would likely see its last tasks refused (safe: refused, not failed).
  Needs Alistair: free files elsewhere, or stop the intake at ~44 of 69, or smaller rounds.

Files: 190994
State: needs-you.
