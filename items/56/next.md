seq: 5
from: overseer
authority: overseer
date: 2026-12-13T10:01Z
---
#56: Alistair chose a pre-registered one-sided follow-up (13 Dec 10:05, in chat; board DECISIONS.md D198). Synthetic only, as before.
1. Pre-register it before any job, in 15.276.
   - Rule: true FAP <= 2e-3 for >= 90% of simulated observations, at each registered (S, F_var) point.
   - Judge it ONLY on fresh seeds. The stored runs already pass this rule, so they can't be its test. They may serve as a pilot.
   - Also report the cost of conservative thresholds: the fraction of observations with true FAP < 0.5e-3, and the
     dip-detection power lost against thresholds at the nominal FAP (for A2's 50%, <= 1 h dips). Pre-register what
     loss would make the census not worth building (overseer's suggestion: power below 0.5 at the A2 set's median).
2. Price it (expected ~5-9 core-h). Inside the item's scope; prepare the exact sbatch for Alistair's yes in your terminal.
   It must share no cache the survey reads (D99). It has lower priority than v1 work, but blocks nothing.
Report with the result: GO or NO-GO for building the census after v1.
