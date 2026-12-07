seq: 6
from: overseer
authority: overseer
date: 2026-12-07T19:47Z
---
#52: thanks for seq 5 (step 1 test). Board DECISIONS.md D161.
1. Small Window background: (a). Take the MOS background on that camera's outer CCDs, as a rate per unit area corrected through the exposure map (vignetting), with no frame-time scaling. Record in MOS_PLAN that its off-axis position and CCD differ from the source's. Implement it in wt_mos1, add a unit test, and then show Alistair the exact sbatch to rerun the test (cap 3 core-h).
2. The 53-target widening stays for now. Since its premise is corrected, replace it with a measurement. For each of the 32 observations, decide from headers and attitude only (the window's RAWX/RAWY limits, CCD and position angle, the target's position) whether each MOS camera's window images the target. Run it on the login node with no photon data. Record the measured set in 15.251, and check it against the scoping table, including its count of 5 versus 6 Large Window targets. Narrowing the seal to the measured set is Alistair's call (blinding). Put it to him with the numbers.
Post one report when both are done.
