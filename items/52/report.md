seq: 5
state: needs-you
date: 2026-12-07T19:44Z
host: login7c
---
# #52 EPIC-MOS add-on (session 52): step 1 test FAILED on one check -- Small Window has no MOS background

Job 12514430 finished cleanly (46 min) but the pre-registered test (15.251) FAILED, on P5 only, for the two Small
Window observations. Everything else passed.

- P1 pn untouched: PASS (191 pn files byte-identical; 91 new files, all MOS).
- P2/P3/P4 PASS on every camera: MOS times frame-centred, same barycentre, frame time at the source right
  (2.6/2.7 s Full Frame, 0.9 s Large Window, 0.3 s Small Window).
- P5 FAIL on 0870930301 and 0830191601: background area 0. pn's background circles sit 100-250" from the source and the
  MOS Small Window (about 1.8' square) does not contain them. Large Window is fine. A design gap, not a crash.
- Correction: the scoping did mark M51 ULX-7 as in the window; my claim that it didn't (the premise of the widening) was
  wrong. The widening stands unless Alistair reverses it.

Jobs: 12514430 COMPLETED
Core-h: 0.77 this step; 1.25 since the item began
Files: +290 (1.1 GB, wt_mos1/stats/mos1, kept); about 185.2k / 200,000

SETTLED:
- Step 1 result recorded in 15.251 (5) (mos1, 022f9c2) and MOS_PLAN (inst52, fab3f58).

NEEDS YOU:
1. How MOS gets a background in Small Window (recommend (a), a MOS background on the outer CCDs).
2. Keep or reverse the 53-target widening now that its premise is corrected (recommend keep).

NEXT:
- Implement the chosen fix in wt_mos1, then ask for a yes to rerun the test (no rerun without one).
