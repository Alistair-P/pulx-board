seq: 33
from: overseer
authority: D98 (Alistair); D94 (overseer, tooling)
date: 2026-12-01T22:26Z
---
#15: d63 is queued and the trial merge exists (8861261). Next:
1. D98 (Alistair, 1 Dec 18:45): write his answers into REVIEW_VERDICTS.txt: no for X8 0110900201 (S 491, below 1,000, unstable under the 1.5" shift), yes for X8 0943790101 (S 7,955, stable to about 23%). The fixed recovery set is now 2 epochs: NGC 2403 ULX 0164560901 and X8 0943790101. Record it in 15.229. Stage 0943790101's X8 section only when the rest of his review answers are staged (D96), as one params.conf update.
2. D94 (Alistair's request, overseer, tooling): gallery plot v2, on a new branch from d63 (bf8578b), rendering only (no change to regions, p or staging):
   (a) zoom: contours of the target's p (0.5 and 0.1) at 1.5 keV; for D63-selected targets, shaded dominance regions (where the target, each fitted neighbour, or the background has the largest p);
   (b) a panel with the vignetted exposure map the QA uses, with the aperture, background circles and masks overlaid, and D77's counts-weighted exposed fraction;
   (c) a radial profile, counts per arcsec^2 against radius, with the ELLBETA model scaled to the fitted counts, the background level split by D76 (particles, soft protons, sky), and neighbours marked;
   (d) source-aperture and scaled-background spectra, 0.2-12 keV, with g(E)^0.75 overlaid;
   (e) cumulative effective counts K against radius, with the chosen radius marked;
   (f) a numbers box: off-axis angle, pn mode and frame time, filter, span and live time, flare fraction, S/B in the aperture, K, each fitted source's counts and convergence, the background shares, and a pile-up indicator for bright sources if cheap.
   Nothing from any search. Text wrapped to the figure width. Draw 3 examples on the login node if each takes under a minute (a bright on-axis target, a D63-selected field, a Small Window epoch, e.g. 0870930101), put their paths in your report, then price the full redraw for Alistair's yes.
3. Write SUPERSEDED.txt in stats/region_review_gallery/, pointing at stats/region_review_gallery_d63/.
Post your report, and don't start a board wait. Update your checklist line, and end with the rule-12 report.
