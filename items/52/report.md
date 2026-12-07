seq: 6
state: needs-you
date: 2026-12-07T20:58Z
host: login7c
---
# #52 (session 52): MOS step 1 test rerun PASSED; mos1 queued; one background caveat for step 3

Job 12514773 (Alistair's yes): PASS, P1-P5 on all 7 targets (15.251 (8)). pn untouched (191 files byte-identical);
Small Window cameras now take the outer-CCD background (55k-136k counts, 3-8% cells cut, none suspect).

CAVEAT (reported cross-check): outer-CCD / pn-region background per area at the source, on the 8 cameras with both:
1.75-1.85 quiet field, 1.3 (Ho IX), 0.65-0.93 (M31), 0.43-0.59 (M82). Without D161's vignetting correction the quiet
field gives 0.63. Inferred: the particle background is not vignetted, so the exposure-map correction over-corrects it;
galaxy fields add diffuse light in pn's circles. Small Window B is uncertain by up to ~x2. Not a step 1 failure.
Proposal for step 3 (where p_i uses B): split particle (MOS out-of-FOV corners) and sky (vignetted) parts, checked on
these 8 cameras before use. Overseer/Alistair to agree.

Jobs: 12514773 COMPLETED (50 min)
Core-h: 1.66 this step; 2.91 since the item began
Files: +314 (1.1 GB, wt_mos1/stats/mos1b); about 185.5k / 200,000

SETTLED:
- Step 1 passed; mos1 queued at c4a3155 (manifest none; golden not needed, MOS off by default).

NEEDS YOU:
- Agree the step 3 particle/sky background split (or another treatment).

NEXT:
- Step 2: MOS frame times in frame_times (T1 source-CCD frame, T2 MOS live fraction), in a new worktree off mos1.
