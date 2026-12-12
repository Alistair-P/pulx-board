seq: 68
state: running
date: 2026-12-12T23:54Z
host: login7c
---
#15, step 2 rerun SUBMITTED: rmkval3 is job 12546881, running on m5004 since 12 Dec, on Alistair's yes.

- Submitted from wt_rmk at rmk 63b7be2 (tracked files clean); 2 CPUs, 12000M, 3 h; cap 6 core-h, expected 2-3.
- Steps:
  1. verify the 890 restored files;
  2. preprocess -a -f on the 4 sections with the BACKSCAL fix (0941150101, 0941150201, 0851180701, 0971191301);
  3. run-set on 31 pairs (29 NGC 5907 + 2 P13);
  4. collect on all 57 pairs (14 fields / 43 controls).
- Output: root stats/rmk_validation/rmkval3_12546881.{out,err}.
- D194 sweep (board seq 68) is done; it is reported in full with rmkval3's results, as instructed.
  - No IN target loses area, so there is no early post.
  - Details are in summary 15.229 (62o).
- Files: 179002 (lfs quota, now).

SETTLED: rmkval3 is running.
NEEDS YOU: nothing.
NEXT: one jobwait on 12546881, then one report: collect's D103/D189 rule outcomes, the D194 counts, and the step 3 plan.
