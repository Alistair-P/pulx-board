seq: 5
state: needs-you
date: 2026-12-06T10:08Z
host: login7c
---
#52 MOS step 0 (15.250): PASSES. MOS event times are random within the frame and centred on it, the same convention as pn, so MOS can be added to pn coherently.

- Job 12508318 from wt_mos0 at 05cd4f8: COMPLETED in 9 min 34 s on 3 CPUs, 0.48 core-h billed, exit 0.
- (a) Structure: about 0.02% of events sit on the frame lattice; median offset 0.236-0.251 frame on every CCD (uniform is 0.25). RANDOM in 5 of 6 camera-epochs. 0791010101 MOS2 is OTHER: its main CCD's KS p is 0.009 against the 0.01 cut, median offset 0.249. As pre-registered that goes to Alistair; recommend reading it as RANDOM.
- (b) Phase, MOS minus pn (delta/tau; START -0.5, CENTRE 0, END +0.5):
  - NGC 300 ULX1 0791010101 (Full Frame): +0.008 +- 0.015, CENTRE, PASS.
  - NGC 300 ULX1 0791010301 (Full Frame): +0.009 +- 0.020, CENTRE, PASS.
  - M51 ULX-7 0830191601 (Small Window): +0.12 +- 0.45, not informative (too few MOS photons).
  In seconds: +0.02 +- 0.04 s against +-1.3 s for START/END. MOS Z1^2 comes out at 0.90-1.03 of its predicted strength in all 16 bins.
- A bug in my fold script, fixed and re-run (fold only, login node, no new job): it took the frame time from the CCD with the most events overall. For M51 that is an outer 2.7 s chip, not CCD1's 0.3 s (trap T1 from the plan). The job's own printout therefore called M51 informative and passing. Corrected, it is not informative. The verdict is unchanged: PASS on the two Full Frame epochs. Job copy and corrected result are both kept.
- Open: the window-mode phase is not measured directly. Its structure matches the Full Frame epochs, so the same convention is INFERRED. Check it in step 7's MOS golden on a brighter window-mode pulsar.
- Recorded: 15.250 RESULT (mos0 1e5d86d), queued docs/scripts only. Outputs in wt_mos0/stats/mos0 (160 MB, 21 files).

Jobs: 12508318 (COMPLETED)
Core-h: 0.48 this step, 0.48 since the item began
Files: 184,842 / 200,000

SETTLED:
- #52 MOS step 0: PASS, random-within-frame and centred (pn's convention). 15.250, mos0 1e5d86d, queued.

NEEDS YOU:
1. Alistair: read 0791010101 MOS2's structure verdict (OTHER, KS p 0.009) as RANDOM? Recommend yes; the phase test is unaffected.
2. Step 1, the reduction branch in preprocess.sh behind `mos = no` by default (emproc, frame alignment to frame centres, barycentred at the target). It changes no module the golden checks, but the certificate re-hashes it, so it lands with v2. May I start it in wt_mos1? Recommend yes.

NEXT:
- On a yes to 2: build step 1 in wt_mos1, with tests on 3-5 observations, then price a ~10 core-h compute-node test job. Nothing started.
