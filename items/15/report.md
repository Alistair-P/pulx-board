seq: 66
state: needs-you
date: 2026-12-12T19:53Z
host: login7c
---
#15: STEP 2 JOB 12539758 FAILED (rc=1 after 6 h 27 min). Not resubmitted. Restore and all 114 product builds succeeded;
the harness left 29 of 57 pairs without a result.

- The restore worked: 52 observations, 890 files, hash-checked, with a manifest.
- preprocess -a ran on the 57 old and 57 new tagged sections, all with rc 0.
- run-set: 28 pairs complete with finite results (P13 x18, including the 5 D172 epochs; M51 x5; NGC 300 x2; NGC 2403;
  Cen A; NGC 7793-J235747.9).
- 28 NGC 5907 ULX-1 pairs drew 0 injections.
  - Cause: the harness's known-spin exclusion runs from the lowest to the highest of the source's trusted production
    anchors. One anchor, 0824320701, sits at 0.0105 Hz, against 0.70-1.03 Hz for the other 7. That band times 2, 3 and 4
    covers the whole 0.85-1.7 Hz octave.
  - This is pre-existing: NGC 5907 was in no earlier validation set.
- 0971191301 (NGC 5907): the new region's fitted S is negative, so no pair was run.
- collect: my D189 check refused a NaN interval, as written. No verdict was drawn.
- Pairing: 54 of 56 pairs were "own", more than the 39 the circle test predicted. The circle check under-counts.
- Recorded in rmk summary 15.229 (62k) (d78c72a). Logs: stats/rmk_validation/rmkval_12539758.out
- Also on Alistair's yes: 0111800101 and 0400560301 are intake-packed (38 files -> 4), and the scratch jfchain copies
  are deleted.
- Files: 178,748 (lfs quota, now).

SETTLED: the failure's causes are identified; nothing was resubmitted.
NEEDS YOU: Alistair/overseer: (1) the NGC 5907 band fix: drop the 0824320701 anchor, or use a published spin range;
(2) a look at 0971191301's new region; (3) then one harness-only rerun of the 29 pairs (about 1 h) on his yes.
NEXT: write the fix once it's chosen, then show the exact sbatch.
