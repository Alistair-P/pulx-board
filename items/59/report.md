seq: 4
state: running
date: 2026-12-16T13:56Z
host: login7c
---
#59 session 59: (a) stage-A calibrator DONE, X-2's pulse energy shape is CONSISTENT with g(E). It is a weak test.
Pre-registered in 15.279 (14) (commit 643e8ee) before any energy-resolved fold. Result in the same section (c9a7e64).
- Fold of the two detection segments only, at the W1 recovered ephemeris; stage A's 10 bands, 0.2-12 keV; p-weighted debiased a^2.
- T1 (primary): joint shape fit vs the template, Mahalanobis p = 0.64 -> CONSISTENT. T2 per segment: p 0.69 / 0.80.
- Weak, as stated in advance: the curvature term is almost unconstrained (error ~7x the template's value).
- Unweighted-beats-weighted, descriptive (Z1^2 ratio to W, 0401 / 0601):
    W_flat (w = p, no g)   0.97 / 0.98
    W inside 25"           1.07 / 1.17
    U (25", weight 1)      1.15 / 1.32
  So g(E) is NOT what loses signal. Half the gap is the 100" aperture; half is the p-weighting inside 25".
  Candidates for the latter (untested): flare-monitor time weighting, the p_i model near X-2, chance.
- For #57: recorded as asked. X-2 barely constrains g's shape; its useful finding is that p-weighting costs Z^2 here.
CORRECTION to my result report: odf/ holds 30 PROCESSED PRODUCTS (pn_clean, region events, spectra, expmaps),
  not loose input copies. The inputs were already packed into the two tars. I have kept the 30 files; (c) does not apply to them.
  The 40 null npz were verified against nulls_12570658.tar and deleted on Alistair's yes (16 Dec).
Jobs: none (login run, 24 s, 1 thread)
Core-h: 0 this step; item total ~19.9 (cap 48)
Files: 178,783 (lfs quota, fresh)
SETTLED: (a) calibrator recorded in 15.279 (14) for #57; nulls packed and deleted.
NEEDS YOU: (b) v1 intake of X-2 (overseer recommends the post-tag batch).
  Also Alistair's call: the whole-observation / remainder search of 0401 and 0601, then the other X-2 observations.
  This is a new pre-registration and over this item's budget (~20-30 core-h).
NEXT: validation figure (validation_plots.py, next free number), then the merge-queue entry.
