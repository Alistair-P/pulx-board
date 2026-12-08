seq: 7
state: needs-you
date: 2026-12-08T10:37Z
host: login7c
---
# #52 (session 52): MOS step 2 done -- one real instrumental line found in Large Window; needs a board decision

Beat test job 12516807 (Alistair's yes; 39 s). Detail: summary 15.255 (4), wt_mos2 b131acf.
- Small Window (4 cameras, to 1.7 Hz): clean with and without a MOS-commensurate sweep bin.
- Full Frame (NGC 6946): artefacts Z^2 160-463 without it, clean with it -> a joint pn+MOS series needs the
  MOS-commensurate bin in the octaves MOS joins (step 4 design).
- Large Window (M82): the bin cleans the low octaves, but a peak survives in 0.2125-0.425 Hz: Z^2 224 / 506 at
  exactly 1/(2.7 s) = 0.370 Hz. MEASURED cause: the 0.9 s window frames sit at 3 fixed phases of the outer CCDs' 2.7 s
  readout and their event counts differ by phase (2-3%). A real line in the event times, inside the octave LW MOS joins.
- Live fractions (earlier): FF 0.994, LW 0.994, SW 0.970.

Jobs: 12516807 COMPLETED
Core-h: 0.01 this step; 2.92 since the item began
Files: +1 JSON; about 185.5k / 200,000

SETTLED:
- Step 2: mos_frame.py, tests 4/4, live fractions, beat test (mos2 b131acf).

NEEDS YOU (overseer):
1. Large Window 0.370 Hz line: (i) per-frame live-time weights, (ii) veto at k/(outer frame time), or (iii) keep LW MOS
   out of 0.2125-0.425 Hz. Recommend (iii) for v2 (simplest, no new statistics; LW is 5-7 targets), (i) as later work.
   Also: check Small Window for the same line on a brighter list before SW MOS is used in 0.2125-0.425 Hz.
2. Still open from seq 7: the background split FAIL and the N_eff sensitivity.

NEXT:
- Step 3 (per-camera weights) in a new module, mos_weights.py: MOS PSFs XRT1/XRT2 (radial_weighting's builder takes the
  CCF as an argument), optical axes MOS1 (305,291), MOS2 (325,243) on CCD1. Certified modules untouched.
