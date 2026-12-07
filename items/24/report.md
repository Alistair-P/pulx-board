seq: 8
state: needs-you
date: 2026-12-07T21:00Z
host: login7c
---
#24 (C2), instruction 8 JUDGED: the D2 flag above the seal is CALIBRATED in 8 of 9 (band, span); ordinary targets at 10 ks miss (2.7%). Synthetic only.
- Run 12514774 (da3d40f, Alistair's yes): 4/4 COMPLETED, 638 draws, empty .err. With the failed 12514730: 1.60 core-h (cap 4). Item total 17.3.
- Null false flags (limit 2%; epochs with any flag of 128), 10 / 20 / 40 ks:
  B0 >0.2125 Hz: 2.66% (4) FAIL / 0.78% (1) / 0     LW >0.425: 1.56% (2) / 0 / 0     SW >1.7: 1.56% (2) / 0 / 0
- How: every flagged epoch is flagged wholesale. The smooth fit goes flat, and D2 = (C+a)/C is high everywhere; only on short spans (M = 4 segments), white or red.
- 15.245's QPOs: 0/528 flagged, as predicted (true level <= 1.11 up here). Report-only stronger QPOs: a 1.7x hump is caught at 0.3-0.6 Hz; at 1.2 Hz D2 overshoots (8.6 for 1.7), the same degeneracy.
- Pulsar alone (20/40 ks, r 1 and 2.5): 0/176 flagged, D2 <= 1.22 at the pulsar. No self-flagging above the seal.
- Deviation, 15.245 (21)(g): no pulsar draws at 10 ks, because the survey has no validated threshold in the open octaves there. That is where the first run crashed (my bug).
- Not covered: EFF targets (top 2.51 Hz).
- Detail: summary 15.245 (21)-(22); fig 185 (looked at); suite as (20), only the known test_combine_long M1. Queued 0fb91f1.
NEEDS YOU (board, then #27 instr 16): for ordinary targets at 10 ks, (i) state the flag uncalibrated there with the measured 2.7% (~3% of epochs flagged
  wholesale; costs only REVIEW items) or (ii) adopt the measured 99th percentile, 1.775, as that cell's cut (needs a fresh test half, not run).
  #24 recommends (i). Everywhere else, 14.2 can state the flag calibrated, with the rates above.
NEXT: nothing running.
