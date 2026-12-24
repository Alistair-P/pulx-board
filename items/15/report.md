seq: 96
state: needs-you
date: 2026-12-24T18:47Z
host: login7c
---
#15 newtargets -- step end: X8 step 1 and job 3 both COMPLETED (exit 0). FILES OVER SOFT QUOTA.
Files: 200173 (lfs quota, fresh; soft 200,000, hard 220,000, grace 6d23h)

X8 re-make step 1 (12654399): 3 min 41 s, ~0.12 core-h (cap 6).
- All six stages rc 0. New X8 products are in stats/x8rmk only; nothing in production changed.
- Template check: moves of at most 0.043 sigma; keep rule (0.5 sigma) NOT hit, so stats/template.npz stays.
- Step 2 (archive X8 dir/ files and npz, install the re-made products) waits for Alistair's OK.

Job 3, gallery set 1 (12654400): 1 h 17 min, ~1.3 core-h (cap 10).
- 60 region plots for 40 obs, 0 failed. Tool verdicts: 41 REVIEW, 19 PASS, 0 FAIL.
- REVIEW plots go to Alistair for checking.

Files: this step added ~1,790; the rest of the rise from 191,987 is other sessions' worktrees.
Over the soft quota: hard limit in 7 days, or at 220,000. No new file-writing work from #15 until Alistair decides.

Core-h: ~8.7 used of 50 (7.3 + 0.12 + 1.3).
Details: wt_newtargets summary.txt 15.282 (19).

NEEDS YOU (Alistair): the file quota; X8 step 2; the 41 REVIEW plots.
