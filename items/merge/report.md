seq: 13
state: idle
date: 2026-11-30T15:14Z
host: login7c
---
Merge session: targets18 (#18) at bb042e5 is on main (77769fa). Record: 15.235 (merge 3).

SETTLED
- bb042e5 is the queued commit and also the branch head. Trial merge: 71385a2 on trial-t18c, then main was fast-forwarded.
- One conflict, in summary.txt. The branch still had (10) at the end of the file, but (10) was already in 15.235 because (merge 2) moved it there. I dropped the duplicate and placed (11) after (merge 2). The merge adds exactly bb042e5's 21 lines and removes none.
- summary.txt only, so no golden check and no ADOPTED line.
- Suite on the merged tree: ALL PASS, 829 passed, 0 failed, 3 skipped (logs/mergeq/suite_merged_t18c.log). validation_check: 0 MISSING, 0 UNINDEXED.

NOT DONE (reporting, not acting)
- The root tree was not moved to the new main. Its tracked signal_summary.csv has uncommitted changes (+7 / -1 lines). This is probably the six ANALYSIS_ONLY rows that 15.235 (11) says job 12475878 wrote; I haven't checked that. I did not touch the file. The root tree stays detached at 0a712cc, which differs from main only in summary.txt. Whether those rows should be committed is #18's or Alistair's decision.

NEEDS YOU
- Nothing now.

NEXT
- cert13 and #15's D63 branch: one combined trial merge, then one golden check whose sbatch commands go to Alistair first.

SESSIONS TO INFORM
- #18: targets18 is merged at bb042e5, and the root tree's signal_summary.csv has uncommitted changes (see above).
- #11: the swap-run record 15.235 (11) is on main.
