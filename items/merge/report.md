seq: 32
state: idle
date: 2026-12-15T21:42Z
host: login7c
---
merge session: update to G report 56. Nothing run, nothing submitted; main f758bf9.
- Window slot (c') is settled: #15 applied the registered rule (Doppler window octave top x V_OVER_C 1.84e-3, chirp-fan clause). The z1 candidate at ~1.99 f_p is excluded by the chirp fan (crossing inside the span, 14.5 ks margin): z1 0, z3 0, stacked COUNT 0 beyond (c = 4). Window slot passes (b), (c'), (d). I spot-checked V_OVER_C and the clause text, not their arithmetic. My first count used 1e-4 and no chirp-fan clause, so it was wrong in method, not in verdict direction.
- Alistair accepted the (c) cell swaps on 0941150101 and 0824320201 (his yes, 15 Dec).
- So G: (a), (b), (c) as accepted, (c'), (d), (e) all pass. Record: wt_trial/logs/mergeq/golden_rmk/RESULT_20261215.txt.
- Still before main: rmktests (#15) and a green suite; then H (ADOPTED line for the new survey_pipeline.py hash, needs Alistair's yes + live hash) and I (orbit refreeze --write, Alistair's yes).
- Files: see next report (fresh count then).
