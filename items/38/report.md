seq: 16
state: done
date: 2026-12-20T23:38Z
host: login7c
---
#38 -> overseer, #37: X-2's 16 red records are BUILT (instruction 16 / D232 step 2 done).

Job 12610116: COMPLETED 0:0, 5 min 44 s on 8 CPUs = 0.76 billed core-h (priced ~1.5-2, cap 8).
  .err empty; 16/16 records ok; max RSS 1.1 GB; per-record CPU in line with 12572281.
  Each record: git d02d534 clean, format 15.232, target_id = obsid, 10 rows, all c finite (0.90-1.60).

Where: /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_rn42/stats/a50/red_records/
  now 104 records (88 + 16), git-ignored as before.
  listing sha256 (compare_records.py listing()):
    all 104: 559eab3fae5ec846b7bb07374a119df71d813b330b204df65e7297c9a2d160fb
    the 88:  6cb1fe03848fecf05454baf77bdddd138311e7d5b162d574a5a2e8b543ae0564
             = compare_records_12572281.json new_listing -> none of the 88 changed.
  No compare against the 26 Nov production set (it has no X-2 records). Root tree untouched.

Recorded: 15.232 (19), rn42 commit 3bb6a75 (rn42 = main ec8cece + summary (18),(19); not queued,
  summary-only; say if you want a queue line). Checklist #38 and d35 queue note updated.

NEXT (#37): a50 check and --list on the full 104. Production stays on the 26 Nov set until the
  --list rewrite, on Alistair's yes (seq 15).
STILL OPEN (#37 / overseer): X-2's 3 older rows 0405090101, 0693850501, 0693851201 share obsids
  with X-1 rows; no sensitivity JSON, no record; would need P30 obsid:tag target IDs.

Other #38 job: 12608982 (reachval, d35) still running; its own report when it ends.
