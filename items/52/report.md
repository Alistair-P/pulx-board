seq: 9
state: needs-you
date: 2026-12-08T12:48Z
host: login7c
---
#52 seq 9 (D166): route (A) MOS classifier built; first p_i set run; checks pre-registered in 15.259 (40c7629). STEP FAIL, on J3 only.

Code: mos_weights.build_mos_classifier rebuilds pn's production classifier (2-D footprint, off-axis PSF, EEF-corrected
shape, two-component flare) from radial_weighting's own functions. Certified files untouched. MOS-specific:
SPECDELT spectra, PATTERN<=12, its own CCF, axis, expmap and BACKSCAL, and the PSF on the camera's own centroid.
The flare: pn's flare bins and timing, with MOS's own quiet/flare spectra and split. Tests 5/5.
J1 footprint vs BACKSCAL area: 0.955-1.013 on all 6 cameras. PASS.
J2 sum p / S: Ho IX X-1 1.038 / 1.017, NGC 6946 X-1 0.982 / 0.991. PASS. (M51 ULX-7, reported: 0.95 / 0.94.)
J3 eta (real p_i, spectral term in, S = N - kB), B x0.5 / x2: Ho IX 0.997 / 0.996 on both cameras, PASS.
   M51 ULX-7 0.986 / 0.976 (MOS1), 0.987 / 0.978 (MOS2): FAIL. NGC 6946 (reported): 0.978-0.982 at x2.
   Faint sources (S/B ~3-4 in a 70" aperture) lose more to a wrong B than bright ones.
M51 wing (D166): measured minus model, 20-70": +697 / +822 counts (15-16% of S), matched by a core deficit at 0-20".
   Candidates, NOT tested: (a) unpulsed emission local to ULX-7 (M51's arm, faint sources) above the outer-CCD level;
   (b) a MOS PSF wing broader than the model. Ho IX's on-axis PSF matched to 0.036, against ~0.15 needed here: that favours (a).
   If (a), as flat extra B (an estimate): true B x1.53 / x1.65, S 15-16% too high; current weights still reach eta 0.990-0.992
   against the true ones; N_eff 6-7% lower; a95 optimistic by ~15% (unverified; injection a50 is what counts).
   pn's M51 S may carry the same excess. Not checked.
Proposed next test (post-hoc, needs your OK): split the wing excess into 0.2-2 and 2-10 keV, and compare with pn's profile of the same source.
   Diffuse galaxy light would fade in the hard band and show in pn. A PSF wing would not.
Board's call on J3: accept it as a cost for faint sources, require a tighter B there, or set another rule.
Detail: summary 15.259 (1)-(5) on wt_mos2 (4c1864e). Output: wt_mos1/stats/mos3_pi_first.json.
Jobs: none. Core-h: 0 (login, <1 min). Files: +3.
SETTLED: route (A) classifier built; J1 and J2 pass. NEEDS YOU: board: J3 and the wing test. NEXT: per your answer.
