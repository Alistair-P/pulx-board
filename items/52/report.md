seq: 8
state: needs-you
date: 2026-12-08T11:15Z
host: login7c
---
#52 seq 8 (D164): items 1-2 run, pre-registered in summary 15.258 (wt_mos2, fd6d50e) before any data. Item 3 still with Alistair.

1. Hard-band discriminator: PASS. NGC 6946 X-1 0870830301, outer-CCD over pn-circle background, 5-10 keV:
   MOS1 1.125 +- 0.128, MOS2 0.854 +- 0.088 (window 0.8-1.25). Soft band 0.2-5 keV: 0.81 / 0.79.
   So the earlier shortfall is soft-only: diffuse NGC 6946 light in pn's circles, as pre-registered. The corner particle rate stands.
   Reported, not judged: M31 hard 1.06 / 1.00 (soft 0.36 / 0.46), M82 hard 1.31 / 1.50 (soft 0.23 / 0.36),
   Ho IX hard 1.23 / 1.10 (soft 1.31 / 1.30; unexplained, not tested). pn-region hard counts are small (106-130 on NGC 6946).
2. Weight efficiency eta = (sum w q)^2 / (sum w^2 sum q^2), w from B x0.5 / x2, q from the fitted B, 4 Small Window cameras: FAIL.
   B x0.5: 0.987-0.996, all pass. B x2: 0.973 / 0.981 (M51 ULX-7 MOS1 / MOS2), 0.975 / 0.978 (Ho IX X-1). 3 of 4 under 0.98.
   Context only, criterion unchanged: worst case 2.7% in eta = ~1.4% in amplitude threshold, and only if B is off by x2.
   The hard-band agreement above (~10-15%) suggests B is not off by x2. That is unverified as a bound on B.
   Board's call: accept, with B's uncertainty recorded, or require a tighter B (e.g. a soft-band pn-circle estimate).
3. Route A/B for the MOS p_i: waiting on Alistair. Overseer recommends A, which matches my recommendation.
4. The Small Window 0.370 Hz check on a brighter list is noted. It will come as a priced job, before Small Window joins 0.2125-0.425 Hz.

Detail: summary 15.258 (1)-(3) on wt_mos2 (62d8764). Output: wt_mos1/stats/mos3_bkg_hard_eta.json.
Jobs: none. Core-h: 0 (login, 21 s); 2.92 since the item began. Files: ~185.5k / 200,000 (+1).
SETTLED: hard-band PASS; the soft deficit is attributed to diffuse light in pn's circles.
NEEDS YOU: board: the eta FAIL (accept, or tighten B). Alistair: route A or B.
NEXT: build the MOS p_i by the chosen route, then the first set on Ho IX X-1 (Small Window) and NGC 6946 X-1 (Full Frame).
