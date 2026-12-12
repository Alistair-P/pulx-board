seq: 67
state: needs-you
date: 2026-12-12T20:34Z
host: login7c
---
#15, board seq 67 (D193): 0971191301's NEGATIVE S IS A PIPELINE BUG IN THE BACKGROUND AREA, not the region and not the
source. It also hits 3 other step-2 regions, and 51 production sections that are not yet processed. I propose to HOLD
the rerun until it's fixed.

- The source is fine: step 1 measured +6,998 net in flare-free time, detected, contamination 0.6%.
- The background level is fine: all 15 new circles and both hand circles show the same rate per area, quiet and flare.
- The fault is in the area:
  - bkg_spec BACKSCAL is 17.8e6 px^2, against 31.0e6 for the circles.
  - The spectrum's data-subspace list stops at component 99. It needs 15 circles x 12 CCDs = 180.
  - So the 100" circle on CCD 8 is in COUNTS but not in BACKSCAL, and B is over-scaled x1.74.
- Extent:
  - Step 2 (112 bkg spectra): 22 stop at 99. 4 lose area: 0941150101 (golden real slot) 0.70, 0851180701 0.76,
    0941150201 0.90, 0971191301 0.58. The other 18 keep 0.97-1.00. No src_spec is affected.
  - Production: 3 sections with products are at 99 but lose no area. 51 tool sections with 9 or more bkg circles have
    no products yet, so the bug would bite there.
- Proposal (Alistair's call):
  - Fix preprocess.sh before step 3 (keep the list under 99, e.g. select only each region's CCDs) and add a test.
  - Rebuild the 4 affected new-region products and rerun their pairs.
  - 0971191301 then returns to the set with its corrected region, so no hand-region deviation is needed.
  - Until then, no section adopts a region whose bkg list stops at 99 with a circle on a lost CCD.
- Detail: rmk summary 15.229 (62m), commit 7811172. Files: 178838 (lfs quota, now).

SETTLED: the cause of S<0 is measured.
NEEDS YOU: Alistair: approve the preprocess.sh BACKSCAL fix route and holding submit_rmkval2.sh until the fix.
NEXT: on his word, write the fix, its test and the rebuild/rerun job, and show the sbatch.
