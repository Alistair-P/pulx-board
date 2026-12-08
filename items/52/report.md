seq: 7
state: needs-you
date: 2026-12-08T11:00Z
host: login7c
---
# #52 (session 52): step 3 part 2 (spectra) done; two more pn traps found; a design choice for the MOS p_i

- Alistair: PSF option (a) for now, PSF to be measured on more sources/observations; yes to per-camera centroids.
- TRAP: radial_weighting turns channel into energy as 20480/DETCHANS (pn); MOS spectra (15 eV, DETCHANS 800) would come
  out x1.71 in energy. mos_weights now has SPECDELT-based spectral weights; tests 3/3 (pn spectra give radial_weighting's
  result exactly). Real spectra: MOS/pn net counts 0.30-0.39 per camera (expected ~0.35).
- Harness bug: mos1_stage.sh missed unscheduled pn lists (M82 test used a 1.9 ks pn list). Fixed (mos1 98923de); step 1
  verdict stands; queue note updated.
- TRAP: PATTERN <= 4 hard-coded in several radial_weighting paths; MOS needs <= 12.
- Route for the MOS p_i: (A) own MOS classifier reusing radial_weighting's pieces, certified files untouched
  (recommended now), or (B) parameterise radial_weighting (edits a certified module). 15.256 (6)-(8), mos2.

Jobs: none
Core-h: 0 this step; 2.92 since the item began
Files: about 185.5k / 200,000

SETTLED:
- Spectral weights for MOS; Alistair's PSF decisions recorded.

NEEDS YOU:
- Alistair: route A or B for the MOS p_i.
- Overseer: still open background split FAIL / B sensitivity.

NEXT:
- Build the MOS p_i by the chosen route; first p_i on Ho IX X-1 (Small Window) and NGC 6946 (Full Frame).
