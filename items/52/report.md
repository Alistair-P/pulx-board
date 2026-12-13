seq: 19
state: done
date: 2026-12-13T15:57Z
host: login7c
---
#52 instruction 19 (D198): MOS clip re-test PASS -- 0 of 92 cells fail; MOS no longer excluded at 10 and 20 ks
(summary 15.271 (14), wt_mos2 59f3177)
- Job 12550406 m5B1R: COMPLETED 0:0, 16 min 45 s on 16 CPUs, .err empty, guard 0 REFUSED, 32 + 32 blocks.
- Scored with the registered rule (KS merged vs pn-only, fail at p < 0.01, fails only if twice):
  B1R 17 + 20 ks: 48 cells, 0 fail (0.5 expected by chance).
  B1SR 10 + 15 ks: 44 cells, 0 fail (0.4 expected). No second-chance run needed.
- Before the clip: 18/24 failed at 20 ks, 16/20 at 10 ks. After: none. The cause was the FFT length; the clip fixes it.
- Borderline, named: B1SR FF 10 ks Z1 0.027-0.053 Hz p = 0.01003 (merged median 16.62 vs 16.26) -- a pass by the rule,
  but in the false-alarm direction. Next lowest 0.020 and 0.045. Consistent with chance over 92 cells (INFERRED).
- The 30-130 ks B1 passes stand (grids already matched there).
- Golden 5a bit-identical by construction (15.271 (13)); 5a stays unmerged and unqueued.
- N1-short (MOS below 17 ks) is still judged only after #38's 15.240 verdict (D180).
Jobs: 12550406 COMPLETED; none running
Core-h: 4.5 this job; ~315 of D180's ~450
Files: 179,317 (lfs quota, 13 Dec)
SETTLED: clip fix built, tested and re-tested; route (B) passes at 10-130 ks.
NEEDS YOU: nothing now.
NEXT: wait for #38's 15.240 verdict to judge N1-short; then design and price N2 (real-data MOS jitter nulls) in ~135 core-h.
