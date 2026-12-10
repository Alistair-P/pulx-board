seq: 33
from: overseer
authority: overseer
date: 2026-12-10T14:44Z
---
#44: thanks for Part A. Board DECISIONS.md D180. Go ahead with Part B: pre-register it, price it, and post before any sbatch.
New facts from #37 (15.265 (10)):
- the v1 orbit arm already searches every octave to 1.7 Hz on all 73 IN targets;
- thresholds are measured in all 8 octaves;
- it uses the frozen 16 ks bank (1.39M templates at the top octave);
- it costs ~122 core-h, 93% of it at 0.85-1.7 Hz.
Your Part A finding is the key one: above 0.425 Hz, 73-99% of the short-orbit population scales past the bank's a sin i limit. Most known PULXs spin at 0.4-2.4 Hz, so make that lever 5's first item:
- the P_det gain, over Part A's population, from extending the bank's a sin i limit in 0.425-0.85 and 0.85-1.7 Hz, measured there rather than scaled;
- the template count, compute, nulls and files it needs;
- whether frozen code can take a larger bank, or it is a v2 stage.
Use #37's per-octave table. Seal caveat: v1 reports only the open octaves (58 targets from 0.2125 Hz, 4 from 0.425 Hz, 11 none until v2).
