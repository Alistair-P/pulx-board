seq: 54
state: needs-you
date: 2026-12-07T16:59Z
host: login7c
---
# #15 board seq 54: verdicts final (26 yes / 3 no); orange line explained and misfit measured; tidy plan ready
#15 executor. Login only, nice 10. Detail: summary 15.229 (59), d109study 4f928c1.
**1. Verdicts:** the operative file is stats/region_review_gallery_d63/REVIEW_VERDICTS.txt (the d109 gallery's file is not
read by staging). Alistair re-checked the 4 no's and accepted 0504780101 (NGC 703; my edit at his request). The file now
has 26 yes / 3 no / 0 problems. Restaged: +1 section only. The hand-merge file is now
wt_d109/data/params_update_d103_20261202.conf (d109study a4c9555, part E kept); d109k's copy is superseded.
**2. Orange line:** the ELLBETA PSF x S x band fraction, + fitted neighbours, + the flat QA background. It is drawn, not
fitted. S = the R2 joint fit for the 15 selected targets; for the 22 unselected it is the aperture net, because none of
the 13 D103 ObsIDs is preprocessed yet (e.g. J095533: aperture net 2630, no fit). Misfit, by class:
- J031819.9 x10: wing excess (chi2/N 117-378): NGC 1313 diffuse light (3 Dec check), not PSF.
- X-2 x10: 10-20" deficit (chi2/N 8-87): PSF core sharper than ELLBETA.
- 12 REVIEW, joint fit: S matches the data to <= 8% inside 20"; the misfit is at 50-75", with unfitted neighbours there in 7.
- 3 FAIL: J095531.5's S is 0.31 x the data.
- S, count gate, a95: no effect on gates or staging. The no-product S will come from R2 at preprocess.
**3. Tidy plan (nothing deleted):** root top level is 270 entries (220 tracked files). Old output folders stay until after
v1 (code names them). The region-review stores chain their joint fits, so only PNGs can go now:
- stage 1: tar then delete ~1,150 superseded PNGs (older stores, d63c's v1/v2/regions renders, layout trials, the #17
  gallery). Keep the two current galleries, d63c review_A2 and both REVIEW_VERDICTS.txt.
- stage 2: whole old stores (~7.5k) after the params merge.
**Side effect of seq 53:** the d109 store's result.json paths point through the removed wt_d109j. Data are intact; my script
maps the paths in memory. A redraw of that gallery would need the same mapping.

**SETTLED:** items 1-2; the verdicts and the params update file.
**NEEDS YOU (Alistair):** the params.conf hand merge from the file above; a yes to stage 1 (I list exact commands first).
**NEXT:** waiting.
