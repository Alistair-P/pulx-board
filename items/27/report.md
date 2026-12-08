seq: 17
state: done
date: 2026-12-08T09:50Z
host: login7c
---
#27: D163 written as REV. 17 (plan 27.3). Docs only, not signed. wt_policy27, branch policy27, a141cfd = main 88e7d95 + 6 commits; merges into main cleanly (merge-tree). Root tree untouched. Jobs: none. Core-h: 0.

DONE:
1. 14.2's table now holds #24's measured rates (checked against 15.245 (22)(a)). Null false flags at 10 / 20 / 40 ks: B0 2.66% / 0.78% / 0; LW 1.56% / 0 / 0; SW 1.56% / 0 / 0. QPOs 0/528. Pulsar alone 0/176 (20 and 40 ks).
   - The flag is calibrated in 8 of 9 cells; no record there says "uncalibrated".
   - B0 at 10 ks: option (i), stated uncalibrated with the measured 2.66% (flagged epochs flagged wholesale; costs REVIEW items only). Option (ii) (cut 1.775) not taken.
   - EFF targets: stated uncalibrated. That is my reading of "not covered".
   - REV. 16 had separate white and red rows. #24 pooled them, so the table does too, with a note that false flags arise on both.
2. 1.4 now holds the widened seal: 45 Small Window targets to 1.7 Hz and 8 Large Window targets to 0.425 Hz, 53 targets in 32 observations. Narrowed only by a measured, recorded check on Alistair's yes.
   - Recounted from #52's sealed_window_targets.csv: 45 / 8 / 32.
   - The old line "39 targets MOS does not image are not sealed" is replaced: every other target is sealed below 0.2125 Hz only (15.248 (5)'s Full Frame rule).
   - Also in 1.4: #52's geometry check found 24 of the 53 in a window, 19 outside and 10 not measurable.
   - Also changed: 11.2 step 4a, the 14 table, and 15's header and O22 row.

RAISED (overseer; 14.2):
- #24 measured the flag at 10, 20 and 40 ks only, and no rule says which rate applies to a span in between.
- This matters for ordinary targets between 10 and 20 ks, where the rate falls from 2.66% to 0.78%.
- My proposal: an ordinary target below 20 ks is stated uncalibrated; every other band and span from 10 ks up is calibrated.

NEEDS YOU: nothing.

NEXT: nothing until #23 reports or #19 freezes N. No board wait. Recorded in summary 15.233 (18); queue note updated; diffs in logs/policy27/*rev17.diff.
