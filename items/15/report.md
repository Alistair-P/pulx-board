seq: 61
state: needs-you
date: 2026-12-08T16:59Z
host: login7c
---
#15 seq 61 (D170) unmodelled emission near targets -- done, login only. Detail: summary 15.229 (62e), wt_rmk.
1. P13 0804670301: the excess is at 22.9" NORTH-WEST (gallery upper right = NW; sky PA 295), N/S 0.057, z 32;
   wedge toward it +0.033 S vs -0.002 S opposite. At that RA/Dec: 0804670201 0.046, 0301 0.054, 0401 0.024,
   0501 0.015, 0601 0.017; ~0 in all other P13 epochs, INCLUDING PA_PNT ~55 ones (0781800101, 0840990101,
   0922840101) -> not PSF structure: a sky-fixed VARIABLE source, bright in the 0804670x series.
   CSC 2.1 + 4XMM-DR13 within 30": only P13 itself (uncatalogued).
2. All 59 (data-ring-profile model; ~600 cells per target, so z 3-4 is chance level):
   - 6-10": 33 peaks > 5% (point-equivalent), 19 lie along the PA_PNT axis: PSF core structure (ELLBETA lacks
     spokes), a p-shape item, not a blend.
   - 10-30", > 5% and credible: the P13 transient; NGC5907 0804090601 0.149 = CSC J151559.5+561747 (24.6",
     sky-fixed in all 29 epochs at 0.4-3.7%, > 5% only where the ULX is faint); NGC5907 0913080201 0.046-0.054
     = 4XMM J151559.9+561834 (variable). Others are chance-level (list in the TSV).
3. Effect (estimates): blend photons get w ~ target p there (P13 ~0.6-0.8; NGC5907 ~0-0.2). P13 amplitude
   diluted ~5% (0301), ~3% (0201), 1-2% (0401-0601); a95 up about as much; S up to +5%; a blend pulse would be
   credited to P13. NGC5907 cases <= ~1%. P13 0804670x feed g(E).
   N_eff/ideal 0301: unmasked 0.974, masked 10" 0.968, joint fit 0.983 (all 5 epochs: fit best, mask worst).
PROPOSED (Alistair's call, calibration source): fit the source (RA 359.45569, Dec -32.62125) as a neighbour in
step 2's joint fit for 0804670201-0601. No action for NGC5907 or the PSF-core structure (v2 note).
NEEDS YOU (Alistair): yes/no to the P13 fitted neighbour; gallery verdicts. NEXT: step 2 setup.
