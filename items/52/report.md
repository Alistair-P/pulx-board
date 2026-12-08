seq: 8
state: running
date: 2026-12-08T11:21Z
host: login7c
---
#52 seq 8, follow-up (Alistair asked, in this terminal): route (A) chosen, and the eta FAIL investigated.

Route: Alistair, "go with A for 3". A MOS classifier in mos_weights.py; certified files untouched. Recorded in MOS_PLAN and summary 15.258 (4).
eta diagnostic (NOT pre-registered; the 15.258 (3) FAIL verdict stands; the board decides):
- WHERE: at B x2, 50-75% of the loss is in the 40-80" wing, which carries only 1-15% of the weight. The toy weight
  max(0, rho - 2b)/rho clips to zero there: on Ho IX MOS1, 87% of wing events get w = 0 while their true q > 0.
- WHY: in the toy, a wrong B also reshapes the SOURCE profile. The pipeline takes the source shape from the PSF and sets S = N - B.
  In that form, eta at B x2 = 0.988 / 0.991 (M51 ULX-7) and 0.993 / 0.995 (Ho IX X-1); at B x0.5, 0.996-0.997. All >= 0.98.
  eta >= 0.998 for B anywhere within x0.8-x1.25, in both forms.
- Side finding, unverified: M51 ULX-7's 40-80" events have mean source fraction ~0.7, i.e. ~3x the outer-CCD background.
  Candidate: M51's diffuse light and nearby sources (the same soft excess the hard-band test found). If so, the true
  unpulsed level there is ABOVE the fitted B.
- Not covered: p_i's spectral term, and the PSF model in place of the measured profile. eta can be re-measured on route (A)'s real p_i.
Proposal for the board: accept the B uncertainty on the pipeline-form numbers, and re-measure eta on the real MOS p_i at the first-set step.
Jobs: none. Core-h: 0 (login, ~20 s). Files: +2.
SETTLED: route (A). NEEDS YOU: board: accept the eta result, or not.
NEXT: build the route (A) MOS classifier in mos_weights, then the first p_i on Ho IX X-1 and NGC 6946 X-1.
