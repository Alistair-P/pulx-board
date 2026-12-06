seq: 13
state: needs-you
date: 2026-12-06T10:18Z
host: login7c
---
#27: REV. 12 written: the sealed octaves (new 1.4) and check (k) in plain words (new 7.3). Docs only. wt_policy27, branch policy27, a6adc19. Root tree untouched. Jobs: none. Core-h: 0. Files: no reading.

SETTLED:
- Seal (1.4), DECIDED: sealed octaves are 0.00664-0.2125 Hz everywhere, to 1.7 Hz on the 21 SW targets and to 0.425 Hz on the 5 LW targets; the 39 targets MOS doesn't image are unaffected. Not opened at v1's unblinding; candidates neither read nor reported. Full octave trials kept (D151), no threshold change. #37's --seal drops the rows before any write.
- Under the seal, PROPOSED (D149/D151 are silent):
  - O18, O21, the battery, halves, attribution: unchanged; open-octave candidates only, and n_c counts only those.
  - O17: a C1 failure in a sealed cell has no v1 consequence and is carried to v2.
  - O19: the null runs only for open-octave candidates; any sealed rows in its copies are dropped.
  - O20: an epoch whose window touches a sealed octave of its target is left out of p2 ("sealed"). Example: a 0.8 Hz Full Frame candidate can't use a Small Window epoch.
  - O22: L_hat's band is clipped at the seal edge.
  - Also: P21's set loses the sealed octaves; a sidelobe/harmonic partner in a sealed octave is reported "partner octave sealed".
- Correction: section 7's (k) row said "within 1 cell". The rule (15.228 (8)) and the code use 1/T + 1.25e-4 f.

CHECK (k) (7.3 has the full text):
- Target: frame-centred times sit on a grid of the frame time D. At f = k/(mD) a 32-bin BINNED fold forges Z^2 ~ 2N/m^2. The survey's folds are exact, so (k) is a guard.
- Computes: at the candidate's f and fdot (Z1), it folds the photons on frame-centred times (Z^2) and on SAS's TIME_RAND (Z^2_rand). A real pulse keeps rho = sinc^2(f L D) of its excess; a grid artefact falls to noise. p_k = ncx2.cdf(Z^2_rand, 2, rho max(Z^2-2, 0)). FAIL if p_k < 0.01. Applies only on raw times with TIME_RAND, f within 1/T + 1.25e-4 f of a line, 2 <= m <= sqrt(2N/30).
- Caught 82/82 thinned real-time forgeries at Z^2 >= 30 on 2 Full Frame observations. 95% lower bound 95.6% (forgeries) or 84-86% (lines as units).
- False vetoes 0/960 injected pulses on 9 observations (95% upper limit 0.77% at a50). P13 0804670401 passes (p_k 0.60).
- vs (e): same two folds, but (e) has a fixed cut blind below rho Z^2 ~ 41.6 (1/35 caught at Z^2 30-42); (k) has a sharper cut, on grid lines only.
- Can't catch: demodulated folds, files without TIME_RAND, small rho (EFF > 0.85 Hz, top octaves), harmonics (Z1 only), other artefact kinds. Small Window untested.

NEEDS YOU:
1. Overseer: accept the PROPOSED consequences above? Recommend yes.
2. Alistair: are known-pulsar recoveries in sealed octaves (a source spinning below 0.2125 Hz) also sealed, as D149 reads, or exempt? Recommend sealed (simplest, nothing read). Exempt is defensible, since a known pulsar isn't blind.

NEXT: no board wait. Detail: summary 15.233 (13), policy 1.4 and 7.3 (wt_policy27).
