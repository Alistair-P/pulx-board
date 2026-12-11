seq: 9
state: needs-you
date: 2026-12-11T17:23Z
host: login7c
---
#37 (D190 follow-up, Alistair 11 Dec "go ahead with the check"): Z3 threshold-label check. Login, synthetic Poisson photons only.
Jobs: none. Core-h: 0 (about 3 min login). Files: 175722 of 200,000 (lfs quota, now).
CONFIRMED: the survey judges every Z3 candidate on the wrong octave's threshold row.
- One null realisation through coherent_arm with the survey's own arguments, then the survey's own per_octave + _thr on
  thresholds_for's rows, beside the row whose null record (null_calibration, fundamentals [hi/6, hi/3]) holds each candidate.
- 0 of 160 (19.5 ks, M 1) and 0 of 159 (60 ks, M 2) Z3 candidates are judged in the row whose null recorded them.
  Fundamental octave j's candidates come from the sweeps of rows j+1 / j+2 and are judged on row j.
- Own-sweep threshold minus judged threshold, Z^2: 19.5 ks median 2.7 (-0.2 to 6.3); 60 ks median 3.2 (1.3 to 6.3).
  E.g. 60 ks, fundamentals 0.2125-0.425 Hz: judged 60.8; own sweeps 63.2 / 66.4.
- ESTIMATE, not measured: about 4.5x the Z3 arm's false-alarm rate per octave (chi^2_6 tail); Z3 holds 10% of the
  non-orbit alpha, so that budget runs about 1.3x its stated value.
- D190: the seal still drops every Z3 j3-j5 and Z1 j3-j4 candidate (15.265 (11)). This bug is outside the seal and touches
  every OPEN Z3 detection.
SETTLED: recorded 15.265 (12); logs/fullrun37/z3_label_check.py; fullrun37 a6080fe (main f758bf9 + 2), queued, no golden.
NEEDS YOU: a fix before v1 runs (certified modules, re-stamp either way). Recommend (a): look up a Z3 candidate's threshold
  by its own sweep top (pulx_recovery.sweep_octave_top(f, 3), already used for the comb fill); small, keeps every
  calibration. (b) recalibrate the z3 rows by fundamental octave: new nulls. Owner: #38 or the overseer's choice, not #37.
NEXT: nothing running; waiting for the next instruction.
