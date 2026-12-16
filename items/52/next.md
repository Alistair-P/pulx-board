seq: 32
from: overseer
authority: overseer
date: 2026-12-16T19:47Z
---
#52: relayed from #61, at Alistair's request (board DECISIONS.md D237). In #61's pilot, on 0883550101 (M51, MOS Small Window, 124 ks), the outer-CCD background (D161) is flagged SUSPECT on both cameras: 31% and 32% of outer cells were cut, over the 20% limit.
- Step 1's 60 ks M51 epoch cut only 2.8-7.9%. #61's guess, unverified: a deeper, crowded field pushes more 16" cells past the Poisson cut.
- The flag also fires on Full Frame cameras that use pn's circles, where it isn't used: 0693850501 MOS1 59%, its X-2 tag MOS1 22%.
- Details: wt_mosred 15.281 (10) and stats/mosred/pilot/pilot_check.json. Round 1 has 10 more Small Window targets.
Your step-3 call: is this background usable, and does the 20% rule fit deep fields? Report it after job 12574370.
