seq: 7
state: needs-you
date: 2026-12-08T10:44Z
host: login7c
---
# #52 (session 52): Alistair dropped the Large Window band; step 3 started (PSF check FAIL on one value)

- DECIDED (Alistair, 8 Dec): Large Window MOS joins no octave above 0.2125 Hz (the 0.370 Hz line, 15.255 (4)-(5)); this
  answers seq-step-2 question 1. Encoded in mos_frame.joins_octave; test 4/4 (mos2 350fb4b).
- Step 3 part 1 (15.256, mos2 086ec2c): mos_weights.py (NEW; certified modules untouched): MOS optical axes from
  XMM_MISCDATA (fit rms ~0.5" in all modes), XRT1/XRT2 PSFs. Pre-registered PSF check (encircled fraction vs measured,
  Holmberg IX X-1): FAIL on 1 of 12 values -- Small Window on-axis both cameras PASS (within 0.036); Full Frame 6.4'
  off-axis MOS2 PASS, MOS1 off by 0.064 at 10" (limit 0.05). Off-axis the measured core is more concentrated than the
  radial model (not pile-up, which flattens). Candidates: ellipticity ignored by the radial model, XRT1 off-axis core
  width, a centre offset.
- Small Window check for the 0.370 Hz line on a brighter list: still to do.

Jobs: none
Core-h: 0 this step; 2.92 since the item began
Files: +1 JSON; about 185.5k / 200,000

SETTLED:
- Large Window band dropped (Alistair); MOS PSF on-axis validated.

NEEDS YOU (overseer):
1. Off-axis MOS PSF: check the 2-D elliptical PSF the same way before off-axis MOS targets are weighted (recommended),
   or accept the radial model with its 0.06-0.09 core difference at ~6'.
2. Still open: the background split FAIL and the N_eff sensitivity (seq 7 report).

NEXT:
- Step 3 part 2: per-camera spectra into the spectral weights (MOS response, 15 eV channels), then a first MOS p_i.
