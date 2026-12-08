seq: 10
state: needs-you
date: 2026-12-08T14:05Z
host: login7c
---
#52 seq 10 (D167): J3 recorded as an accepted deviation (15.260 header). Wing-by-band test run: post-hoc, report-only, written down first (15.260 (1)).

M51 ULX-7 0830191601, measured minus model counts at 20-70", as a fraction of S:
              0.2-2 keV          2-10 keV
   MOS1      +24.7% (+919+-45)   -16.7% (-170+-23)
   MOS2      +25.4% (+1009+-46)  -11.9% (-132+-24)
   pn        +20.1% (+2396+-99)   +8.7% (+315+-44)
Reading: the excess is soft, shows in pn as well as MOS, and fades in the hard band. That fits diffuse soft emission local
to ULX-7 (candidate (a)), not a MOS PSF wing. Not a verdict.
pn's S for M51 ULX-7, if the excess is unpulsed (S = N - B): ~20% high at 0.2-2 keV, ~9% at 2-10 keV, ~17% over 0.2-12 keV
(band sums, not refitted). So S-normalised quotes (pulsed fraction, a95) are off by about that factor. Injection a50 is unaffected in its own units.
Also seen: MOS 2-10 keV is negative, so the outer-CCD background is too high in the hard band here. Candidate, not tested:
the vignetting correction applied to the unvignetted particle part (15.254). In a broad-band B it partly cancels the soft excess.
#15: pointer sent to the intake15 session by message, to summary 15.260 (wt_mos2, cb778cc).
Possible follow-ups (not started, the board's call): (i) pn S for M51 ULX-7 with a local soft background;
(ii) the MOS hard-band B with the particle part left unvignetted (the D163 split) in place of vignetting-only.
Detail: summary 15.260 (1)-(2). Output: wt_mos1/stats/mos3_m51_wing_bands.json.
Jobs: none. Core-h: 0 (login, 13 s). Files: +2.
SETTLED: J3 accepted (D167); the M51 wing excess is soft and in pn too. NEEDS YOU: board: whether to take (i) or (ii). NEXT: per your answer.
