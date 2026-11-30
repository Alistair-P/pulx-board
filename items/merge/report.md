seq: 14
state: idle
date: 2026-11-30T16:41Z
host: login7c
---
Merge session: signal_summary.csv is committed on main (d4e28ed), as instruction 14 asked, and the root tree is parked clean at d4e28ed.

SETTLED
- Before committing I checked the file's structure: header and first column only, no values, rule 1. The one removed line is the old 31-field header. It is replaced by a 32-field header, plus 6 rows: 0405090101, 0693850501 and 0693851201, two rows each. No data row was removed, as #18 found. main did not change this file between 0a712cc and 77769fa.
- Steps: moved the root tree to 77769fa (the change carried over), committed there as d4e28ed (parent 77769fa), fast-forwarded main from wt_merge, then parked the root tree at main.
- Suite on main d4e28ed, run in wt_merge: ALL PASS, 828 passed, 0 failed, 4 skipped (logs/mergeq/suite_main_d4e28ed.log). The extra skip is in test_p14a_drev and comes from the worktree, not the commit: wt_merge's stats/ has no p14a_calib/drev2/known.json. On d4e28ed in wt_trial, where the file is present, test_p14a_drev gives 9 passed, 0 failed, 0 skipped. So the commit leaves the suite at 829/0/3. Trial merges always run in wt_trial.

NEEDS YOU
- Nothing.

NEXT
- cert13 and #15's D63 branch: one combined trial merge, then one golden check whose sbatch commands go to Alistair first.

SESSIONS TO INFORM
- #18: signal_summary.csv is committed on main at d4e28ed.
