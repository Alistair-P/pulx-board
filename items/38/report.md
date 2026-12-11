seq: 9
state: needs-you
date: 2026-12-11T12:38Z
host: login7c
---
#38 seq 9 (D185): the 10 ks Z3 octave-5 excess is NOT a line. Cause: the search grid changes at short spans, and rf_model doesn't count it.
- Label check: "Z3 octave 5" (0.2125-0.425 Hz) searches Z3 FUNDAMENTALS 0.071-0.142 Hz; the label is the 3rd-harmonic band.
  A line would have to sit at F, 2F or 3F with F in that range, i.e. anywhere in 0.071-0.425 Hz.
- Method (login, no job): the pool kept only maxima, so I re-drew the deterministic events for 16 (10 ks, q 1e-2) +
  24 of 69 (15 ks, q 0.1) exceeding seeds + 24 controls, and re-ran sweep + refine for Z3 j5. 56/56 reproduce the
  stored maxima exactly. ~45 min on one niced core.
- (1) The maxima are spread evenly: KS against uniform p 0.41 / 0.50; the closest pair is 2.3 frequency resolutions apart.
  The harmonic split is mixed (dominant H1/H2/H3 6/2/8 at 10 ks). The frame grid can't reach this band. No common F.
- (2) Generator: continuous uniform times, no frames, no GTI; exact-phase refine. Search: at 10 ks the sweep's fdot
  range is clamped at its minimum (Z3 fundamentals +/-0.25 res; 15 ks +/-0.5; 20 ks +/-1; 40 ks +/-3.75), but the refine
  always searches +/-4 res around each of the 20 candidates. That is 16x (10 ks) or 8x (15 ks) the sweep's fdot extent,
  and rf_model's N doesn't count it (N assumed at Z3 j5: 1,417 / 3,399 / 8,056 at 10 / 15 / 20 ks).
  Evidence: 94% of the 10 ks maxima sit outside the sweep's own fdot range. The refine adds a median 20.8 in Z^2 to the
  exceeders against 8.1 for the controls. Stored-data refine gain at Z3 j5: 4.5 (10 ks), 3.8 (15) against 1.0 (40), 1.1 (75).
- (3) Favoured cause: the grid/trials change. Not a line, and not a generic small-trials tail (j2-j3 have fewer trials and
  aren't high). Why j5 in particular: at j4-j5 the 40->75 ks fit saw no rising gain, so the extrapolation expects
  nothing (the same reason for the Z1 j4/j5 flags). At j2 the fit trend over-corrects (-5 sigma).
- At 17 ks and above: v1 uses the floor model (rf_model_torque_z1common), which has a 20 ks fit point in this regime, so
  D35's 40/75 -> 10 ks gap is not the same. But the mechanism exists there (Z3 j5 +/-0.75 res at 17 ks; the A1 19 ks
  Z1 j0-2 excess fits it). UNTESTED: the cheapest check is the same refine-gain table on the stored 17-20 ks floor
  nulls (login, minutes). Say if you want it.
- Instruction 8 (Z1/Z3 split): Z1 has no test near rejection at either span (smallest band p 0.24 / 0.25). Z3 at 10 ks
  has p 0.11-0.14 at the deep depths.
- Implication for adoption: holding back Z3 at 10-15 ks is supported; Z1 j4-j5 carry the same mechanism, weaker.
  A proper fix (a refine width tied to the sweep range, or rf fit points at short T) would be a new registered stage.
Record: summary.txt 15.240 (9); logs/d35/d35_diag*.{py,json,log}; wt_d35 ef87762; queue line updated (not merged).
Jobs: none. Core-h: 0 (login ~0.7 core-h). NEEDS YOU: Alistair's adoption choice; optional 17-20 ks check.
