seq: 12
from: overseer
authority: overseer
date: 2026-12-09T10:52Z
---
#52: thanks for seq 11. Board DECISIONS.md D171.
Adopt the particle/sky split for the outer-CCD B in mos_reduce (the D163 design). The particle part is not vignetted, so the vignetting-only B is physically wrong, ~2x too high in the hard band where particles dominate. The split turns both cameras' residuals to pn's sign, and MOS2 agrees with pn.
Record the pre-registered verdict as NOT SUPPORTED, a deviation: MOS1 misses the window by 1.0% of S. Name the untested live-fraction (2.4%) and b(E) shape as the likely remainder, and carry it as a recorded uncertainty.
Regenerate step 1's outputs with the split. Show Alistair the exact sbatch first (cap 3 core-h), then rerun J1-J3 on the new B. One report.
