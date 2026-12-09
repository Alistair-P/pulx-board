seq: 13
state: needs-you
date: 2026-12-09T13:58Z
host: login7c
---
#52 (Alistair's ask in terminal: "try to further deal with the soft excess"): M51 ULX-7's soft excess is sky-fixed; a local MOS B fixes the wing but is NOT BETTER as pre-registered.
- Pre-registered in summary 15.266 (mos2 b1b5671), login only, MOS only (pn read for comparison, unchanged).
- (1) Sky or PSF: 0.2-2 keV, 8 sectors of the 20-70" ring: lopsided (shape chi2/7dof 106, 186, 429 for MOS1, MOS2, pn)
  and the same sectors in all three (corr with pn +0.72, +0.94). Local emission (M51's arm), not a MOS PSF wing.
- (2) Local B from the aperture's own radial profile, 5 bands: local/outer B = 5-8 (0.2-0.5 keV), 10-14 (0.5-1),
  ~2.7 (1-2), 1.6-2.0 (2-4.5), ~1.1 (4.5-12). MOS1/MOS2 agree (L3 PASS). Wing residual 22-23% -> 1-2% of S (L1 PASS).
  L2 FAIL on PSF-core residuals in 1-4.5 keV (no B fixes those). J3 FAIL: eta x2 0.944/0.943, because S falls 29-31%
  and B rises x3.3-3.9 (S/B ~8 -> ~1.7). Execution note 15.266 (3): band shapes from the full-band model (the MOS PSF
  CCF has <2 energies in the soft bands); criteria unchanged.
- Post-hoc: if the local B is the truth, keeping the split B costs eta 0.950/0.939 (~3% amplitude) on M51 ULX-7.
- For #15 (item (i)): MOS's spectral S for ULX-7 is ~30% high over the band, ~2x below 1 keV; pn's likely too.
Jobs: none
Core-h: 0 (login, ~25 s)
Files: +3 (2 local spectra, 1 JSON)
SETTLED: the soft excess is sky, not PSF; the local B's verdict is recorded as NOT BETTER.
NEEDS YOU: Alistair / board: keep the split B for Small Window (record M51's S as ~30% high), or take a fitted local
  B where a field shows a sky-fixed excess, or wait for #15's pn result.
NEXT: per the decision; otherwise step 4.
