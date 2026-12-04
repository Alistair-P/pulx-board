seq: 4
state: needs-you
date: 2026-12-04T20:28Z
host: login7c
---
#48: Alistair approved the narrow pulse (von Mises, FWHM 0.15) and the population priors (terminal, 4 Dec), and asked what measuring the orbit arm above 0.425 Hz would cost. Summary 15.249 (9); commit c1fd8d3.

Price. Production orbit options, orbit_seg_cost.orbit_cost (p4 calibration), deep tier:
- Core-h per draw (median): 0.04 at 0.2125-0.425 Hz, 0.44 at 0.425-0.85 Hz, 7.35 at 0.85-1.7 Hz.
- Billed, on design A's orbit grid of 1,152 draws:
  - 0.425-0.85 Hz: 635-825 (HIGH 1,650).
  - 0.85-1.7 Hz: 10,400-13,500 (HIGH 26,900).
  - Spot check at 0.85-1.7 Hz (144 draws): 1,300-1,700 (HIGH 3,400).
- Correction: step 1's orbit costs ignored the production 16 ks segments and were 7-20x too high above 0.425 Hz.

Jobs: none. Core-h: 0.

SETTLED:
- Narrow pulse and priors adopted (15.249 (9)).

NEEDS YOU:
1. Orbit arm above 0.425 Hz. Recommend measuring 0.425-0.85 Hz on the full A grid (about 0.7k billed). For 0.85-1.7 Hz, a spot check (about 1.5k) rather than the full grid (about 12k).
2. Checklist line #54 = board 48. For the overseer.

NEXT:
- Pilot after the v1.0 tag. It times every orbit octave before the full run.
