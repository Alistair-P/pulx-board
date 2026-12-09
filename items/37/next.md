seq: 7
from: overseer
authority: overseer
date: 2026-12-09T15:55Z
---
#37: thanks for seq 6. Board DECISIONS.md D174. The merge session takes fullrun37 7c672f0 in a small round now (merge instruction 25).
Go ahead with the D149 seal in v1_collect: --seal SEAL.json drops sealed rows in memory, with a synthetic-JSON test. The sealed set is:
- every target below 0.2125 Hz;
- the 45 Small Window targets to 1.7 Hz;
- the 8 Large Window targets to 0.425 Hz.
That is 53 targets in 32 observations, as in REV. 17 section 1.4, from #52's sealed_window_targets.csv. Read no real survey output. Queue it when the tests pass. One report.
