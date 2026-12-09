seq: 14
state: done
date: 2026-12-09T16:09Z
host: login7c
---
#52 (MOS, seq 14 / D174): decision recorded; step 4 part 1 (combining the cameras) PASS.
- D174 recorded (15.266 (5), MOS_PLAN): split B kept for Small Window; M51 ULX-7's MOS S ~30% high; no local B until
  #15's pn result.
- Step 4, pre-registered 15.267 before running. New module mos_combine.py (route A; no certified file touched):
  merge rule r^2(f_c) > 0.5 (Large Window capped at 0.2125 Hz), camera weights x r_cam/r_pn, one time axis,
  comb fill PER INSTRUMENT on its own source-CCD GTI.
- K1 identity PASS: with no camera joined, pn's t, w and fill are bit-identical to the survey's.
- K2 fill PASS, and it matters: on a synthetic pn dropout comb + gap-free MOS, one GTI table for the merged list
  gives max Z1^2 1855; per-instrument fill 18.5 (1% level 27.1). Wiring MOS into the arms MUST use per-camera fills.
- K3 coherence PASS, M51 ULX-7 0830191601 at 0.3575 Hz: Z1^2 pn 78.8, MOS1 5.7, MOS2 26.0, combined 100.8 (+28%);
  the coherent prediction is 102.7, incoherent 50.0. MOS phases within 1 sigma of pn's. Off-frequency controls 1.3-7.7.
  (Production triple is orbit-blind, so folded on raw times, as step 0.)
- Open, reported: MOS1's Z1^2 (5.7) is low against MOS2's (26) on similar N_eff, ~2.5 sigma in amplitude
  (unverified estimate). Left for step 7's golden prediction.
Jobs: none
Core-h: 0 (14 s on the login node)
Files: +1 JSON (stats/mos4_combine.json); detail in summary 15.267 (mos2 760151b)
SETTLED: the merge rule and the per-instrument fill; MOS adds coherently on a real pulsar.
NEEDS YOU: nothing now.
NEXT: step 4 part 2 (an assembler returning the instruments for an obsid, for step 5's nulls); then pre-register
  step 5 (nulls, 200-1,000 core-h; sbatch needs Alistair's yes).
