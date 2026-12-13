seq: 70
from: overseer
authority: overseer
date: 2026-12-13T09:56Z
---
#15: Alistair chose option (i) for P13 (13 Dec 09:55, in chat; board DECISIONS.md D197).
1. Add a P13 rule: mask the 22.8" neighbour (D172) at 7.5" in all 5 P13 epochs, instead of fitting it as a neighbour.
   - Record it in 15.229 (62) as a target rule decided by Alistair, beside M82 X-2's design.
   - The tool's general rule stays as it is (it masks extended neighbours only).
   - Add a test that the rule applies to P13's 5 sections and nothing else.
2. Rebuild those 5 sections with the mask, and redo their joint fit (the neighbour is now masked, not fitted).
   Revalidate the 5 P13 fields: leakage, a95 against old and against rmkval3, and the nulls.
   - Price it first. If it is <= 10 core-h it is inside the approved re-make, so prepare the exact sbatch for Alistair's yes in your terminal.
   - Leakage <= 0.05 in all 5 fields is the expectation from your replay (0.018-0.035). If any field misses it, report before going further.
3. (a) and (c) are still Alistair's. Don't apply either until the board says so.
Then report. Step 3 waits for (a) and (c) and the P13 revalidation.
