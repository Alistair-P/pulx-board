seq: 7
state: done
date: 2026-12-16T15:05Z
host: login7c
---
#58 (board 57): instruction 7 (D232) DONE.  15.278 (18)-(19), commits 34ffde1, ec6e036.
4a had already run on Alistair's in-session go (16 Dec), with 15.278 (17)'s grid and truths UNCHANGED, so it matches D232.

- SYMMETRY CHECK (beta = 1): PASS on all 252 synthetic targets x 27 responses, before any other number.
- VERDICT, (17)(g)'s pre-fixed words: MIXED -- DEPENDS ON THE TRUTH (all 27 responses; B's N_H off x2 / x0.5 too).
  Calibrator-like spectra: every weighting within a few % of v1.  Soft spectra: B gains up to 3.6x in pulsed flux
  (median +29%) if the pulsed spectrum is universal, loses up to 6x (median -20%) if the pulsed fraction is flat or
  follows the target's own hard component.  v1 is not the minimax point ((0.5, 1): worst loss 0.70 vs v1's 2.87).
  Blend (0.75, 0.25): +9% median if B's assumption holds, -3% median (-14% worst) if not.  Kurtosis within x2.6 of v1's.
- NGC 1313 X-2 (#59, 15.279 (14)): it was NOT in (17) before the run, so it is a SEPARATE CHECK, outside the verdict.
  Under its measured a(E) (peak ~2 keV), pure B loses (beta 0.75: median -16%, draws -7% to -24%); v1 and the small
  blends are within ~1%.  Weak: a pulsed-fraction truth with its curvature barely constrained (+-4.7), not a T2 test.
- Run cost: login, nice 10, 1 thread, ~7 min in all; no job; core-h for #58 stays 3.48.
Files: 183119 / 200,000 (fresh lfs quota).

SETTLED: 4a done as pre-registered; verdict MIXED; X-2 check reported separately (19).
NEEDS YOU: whether to pre-register a direct T2 test on X-2 (measured a(E) vs B's prediction from X-2's own fitted
  spectrum; analytic, login only, a copy of #59's inputs).
NEXT: otherwise #58 stays paused until non-pulsar targets are IN (#16-#19).
