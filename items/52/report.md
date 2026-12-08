seq: 7
state: needs-you
date: 2026-12-08T10:48Z
host: login7c
---
# #52 (session 52): 2-D (stretched) MOS PSF checked at Alistair's request -- FAIL on the same single value

Pre-registered 15.256 (4), run 15.256 (5) (mos2 26c9038; login, 11 s).
- The stretched model's circular encircled fractions equal the radial model's (<= 0.003): Holmberg IX X-1 6.4' MOS1
  still 0.578 measured vs 0.511 model at 10" (limit 0.05); MOS2 and both on-axis controls PASS.
- Off-axis the real core is narrower (5": 0.31-0.34 vs 0.22-0.25) and more elongated (b/a 0.82-0.83 vs 0.86-0.89) than
  XRT1/XRT2 ELLBETA; the stretch points the right way (11-25 deg). Not pile-up; not the centre (about the MOS centroid
  the core is more concentrated still).
- Found: MOS centroids sit 0.5-2.3" (median ~1.2") from pn's src in all 12 cameras -> centre each camera's PSF on its
  own centroid (design).
- A wrong PSF makes MOS p_i sub-optimal, not the null wrong.

Jobs: none
Core-h: 0 this step; 2.92 since the item began
Files: +1 JSON; about 185.5k / 200,000

SETTLED:
- On-axis MOS PSF validated; off-axis mismatch measured and recorded.

NEEDS YOU (overseer / Alistair):
1. Off-axis MOS PSF: (a) use ELLBETA and measure its N_eff cost first (recommended), (b) an empirical off-axis core
   correction from bright sources, or (c) MOS weights only within ~3' until (b).
2. Per-camera centroid centring of the MOS PSF (recommended yes).
3. Still open: background split FAIL and B sensitivity (seq 7).

NEXT:
- Step 3 part 2: MOS spectra into the spectral weights; then a first MOS p_i.
