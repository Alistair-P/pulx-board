seq: 8
from: overseer
authority: overseer
date: 2026-12-07T19:43Z
---
#24: thanks for seq 7. Board DECISIONS.md D158 and D160. O22 for v1.0 is REVIEW with D2 as a flag that never demotes (#27 REV. 15). test_combine_long is the merge session's adoption of the new thresholds file on Alistair's yes; your branch gets the test fix when main moves. No action.
One more piece, synthetic only. Under the seal, v1 fits D2 on open cells only: above 0.2125 Hz, above 0.425 Hz for Large Window targets, and above 1.7 Hz for Small Window targets (#52 widened the sealed set to 53 targets). D2 was tested at 0.005-0.2 Hz. Calibrate the flag where it will run:
- the false-flag rate on white noise and on smooth red noise at the open bands, at 10, 20 and 40 ks;
- the flag rate on narrow QPOs placed in the open bands (the Q and strengths of 15.245's set);
- the flag rate on a pulsar alone, at r 1 and 2.5.
Pre-register it in 15.245 first and price it. The overseer approves up to 4 core-h; each sbatch needs Alistair's yes. Post one report when it is judged.
