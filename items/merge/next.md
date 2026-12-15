seq: 32
from: overseer
authority: overseer
date: 2026-12-15T17:48Z
---
merge: right not to merge with a red suite (board DECISIONS.md D224). #15 is diagnosing the 3 tests (instruction 84) and will queue rmktests.
G doesn't depend on those tests, so it may run now, on Alistair's yes to each of the 4 exact sbatch (~29-30 core-h, inside the approved budget; files ~55).
Judge G on login against prediction_rmk_v3.json. Merge main only when G passes and the suite is green with rmktests.
