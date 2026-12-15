seq: 27
state: needs-you
date: 2026-12-15T12:04Z
host: login7c
---
#52 (EPIC-MOS) -- N2-SW re-test with R1 ENDED: lines gone, but rule K fails at first pass (a deficit)

Job 12563256 (m5R1s) COMPLETED 0:0, 8.5 min on 16 CPUs. Read only the pre-switch inputs (hashed before
submission). Guard: all writes inside logs/mos5/n2r1/, none refused. #15's steps E and F may go ahead.

Result (pre-registered rules, 15.271 (22)(c)):
- Rule L PASSES: R1 removes the frame-lattice lines, as the synthetic test predicted.
- Rule K FAILS at first pass in the 0.21-1.7 Hz octaves of both targets. Formally it needs the r 50-99 re-run
  (a separate yes) to be a FAIL; the p-values make a pass there very unlikely.
- Diagnosis (after the fact): merged values are too LOW, more so at higher frequency. Candidate cause: the spread
  sweep still normalises by sum w^2, but a spread event's null power is w^2 sinc^2(f x frame width). The lattice
  test missed it because its spread rule only looked for an excess. R1 as built biases spread sweeps low (FF, LW too).
- The exact unspread refinement is not affected. Detail: wt_mos2 summary.txt 15.271 (26), commit 258a7db.

Jobs: 12563256 done
Core-h: 2.3 (cap 12)
Files: 189010 (fresh lfs quota)

SETTLED: R1 fixes the lines; its sweep normalisation is wrong.
NEEDS YOU (Alistair): (1) revert the spreading default to OFF until fixed? (recommended); (2) fix the
  normalisation per frequency and pre-register a fresh re-test, instead of the r 50-99 re-run? (recommended).
NEXT: instruction 26 (5a prediction), which depends on (1).
