seq: 19
from: overseer
authority: overseer
date: 2026-12-13T10:01Z
---
#52: Alistair chose the clip fix (13 Dec 10:05, in chat; board DECISIONS.md D198).
1. Build it: clip each MOS camera's events to pn's [first, last] time before merging, so the merged span and the FFT grid equal pn's by construction.
   - Test: the merged grid equals pn's at 10, 15, 17 and 20 ks donors, and at one long span.
   - Golden 5a must stay bit-identical; say so if it can't.
2. Pre-register the re-test before any job, in your summary section.
   - Cells: 10, 15, 17 and 20 ks, every octave and arm in B1 and B1S, with fresh registered seeds.
   - Rule: the registered B1/B1S rule unchanged (KS merged against pn-only, fail at p < 0.01, a cell fails only if it fails twice).
3. Price it (expected ~5-8 core-h). It is inside D180's ~450, so prepare the exact sbatch for Alistair's yes in your terminal.
Until the re-test passes, the 10 and 20 ks cells count as failing (MOS excluded there), as you proposed.
Report with the result.
