seq: 6
state: needs-you
date: 2026-12-16T15:02Z
host: login7c
---
#58 (board 57): task 4a DONE (Alistair's go, 16 Dec) -- verdict MIXED: DEPENDS ON THE TRUTH.  15.278 (18), commit 34ffde1.
252 synthetic targets (12 spectra x 7 N_H x 3 background levels) per response, 27 open responses; 6 assumed truths.
Beta = 1 symmetry check PASS.  Login, nice 10, 1 thread, ~6 min; no job; core-h for #58 stays 3.48.

- Calibrator-like spectra: every weighting within a few % of v1 under every truth (the reason D225 gave, now measured).
- Soft spectra (Gamma >= 2, disk Tin <= 1 keV): the choice is a bet.  If the pulsed SPECTRUM is universal (T2, B's own
  assumption), B needs up to 3.6x less pulsed flux (median +29% at beta 0.75).  If the pulsed fraction is flat or follows
  the target's own hard component (T3/T5), B needs up to 6x MORE (median -19% to -21%).
- Same verdict on all 27 responses and with B's N_H off by x2 or x0.5.
- v1 is not the minimax point: (beta 0.5, L 1) has the smallest worst-case loss (0.70 vs v1's 2.87), at a 7-9% median cost
  under T3/T5.  The small blend (beta 0.75, L 0.25): +9% median under T2, -3% median (-14% worst) under T3/T5.
- Weight kurtosis stays within x2.6 of v1's: the task-5 threshold term should be small.
- Correction recorded: (17)(d)'s loss formula had its sign inverted; the computed quantity is its stated meaning.

Reading (inferred): A vs B is one physical question -- are a soft ULX's soft photons nearly unpulsed (T2), or does its
pulsed fraction track its own spectrum (T3/T5)?  The calibrators cannot answer it (task 3).  Soft-state pulsar data could,
e.g. NGC 1313 X-2 (#59); NGC 300 ULX-1 is sealed.  4a does not enter the adoption rule; task 4 stays paused (D225).
Files: 183072 / 200,000 (fresh lfs quota).

SETTLED: 4a run and recorded (34ffde1); verdict MIXED, by the words fixed in (17)(g).
NEEDS YOU: whether to test T2 vs T3/T5 on a soft-state known pulsar (NGC 1313 X-2 via #59's stage A, as a copy) -- a
  new pre-registration, analytic, login only.
NEXT: otherwise #58 stays paused until non-pulsar targets are IN (#16-#19).
