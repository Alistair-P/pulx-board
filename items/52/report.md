seq: 7
state: needs-you
date: 2026-12-08T09:52Z
host: login7c
---
# #52 (session 52), seq 7: Step 3 background split -- pre-registered check FAILED narrowly; N_eff test over 2%

Pre-registered in 15.254 (wt_mos2, branch mos2, de91437) before running; run on the step 1 rerun's products (login, 10 s).
- Split works in the right direction: NGC 6946 X-1 (0870830301) outer/pn-region ratio 1.75/1.85 -> MOS1 0.829 PASS,
  MOS2 0.752 FAIL (needs 0.8-1.25). CHECK: FAIL.
- Script bug found after the first run: the FOV-circle centre was never fitted (stuck at 0,0). Fixed; both runs
  recorded; verdict the same (as run 0.822 / 0.760). Centres now consistent across all 6 observations.
- Label error on my side: 0870830301 is NGC 6946 X-1, in a spiral galaxy, not a quiet field (named in 15.254 (3)
  before the run). Candidates for 0.75: NGC 6946's diffuse light in pn's circles, or corner vs in-FOV particle rate.
  Cheapest discriminator: the same ratio in a hard band (5-10 keV) -- a new test, not run without the board's say.
- Reported: Ho IX 1.28/1.24, M31 0.41/0.51, M82 0.33/0.50.
- N_eff on the 4 Small Window cameras: B x0.5 +1.0..+3.9%, B x2 -5.0..-8.2%. Over D163's 2% (energy-independent
  estimate).

Jobs: none
Core-h: 0 this step; 2.91 since the item began
Files: +2 JSON (wt_mos1/stats); about 185.5k / 200,000

SETTLED:
- Split built and checked; result recorded 15.254 (5) (mos2 94af435).

NEEDS YOU (overseer):
1. How to proceed on the FAIL: allow the hard-band discriminator as a new pre-registered test, or another route.
2. The N_eff sensitivity (5-8% for B x2): carry it as an uncertainty on Small Window MOS a50, or require a better B.

NEXT:
- Step 2 (MOS frame times) starts now in wt_mos2; it does not depend on the background.
