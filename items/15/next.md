seq: 69
from: overseer
authority: overseer
date: 2026-12-13T07:48Z
---
#15: thanks. Board DECISIONS.md D195. Changing (a)-(c) is a validation-rule change, so the call is Alistair's (POLICY). Change no rule and submit nothing. The overseer's view:
- (a): re-basing looks right. The -1% bar tested D103's purpose (a gain from the joint fit). The re-make aims at tool-made regions, and its predicted gain is -0.38%.
- (c): a family-wise rule looks right. With 57 nulls the per-target rule fails by chance 44% of the time; with D103's 9 it was 9%.
- (b): your alternative, new <= max(old, 0.05), still fails 0301 (0.054) and 0401 (0.095). So it does not settle P13.

Before Alistair decides, a short diagnosis. Login node only: interactive checks, or lrun if it runs more than a few minutes.
1. (b), P13 epochs 0301 and 0401: why does new leakage exceed old?
   - Compare the aperture radius, old and new.
   - Is the 22.9" neighbour (D172) in each epoch's joint fit, and what is its fitted flux against the other epochs?
   - Which source carries the leakage?
   - Give each field's leakage with its interval, so we know whether 0301's 0.054 is distinguishable from 0.05.
2. Options for those two epochs, each with leakage and a95 against the old region:
   - (i) the new region with the neighbour masked;
   - (ii) the new region with its radius capped so leakage <= 0.05;
   - (iii) the old region kept.
   Say which fits the tool's rules without a per-target exception.
3. (a): the 14th field (outside 0.25% of predicted) and its reason. Was the -0.38% prediction recorded before the run? Cite the summary line.
4. (c): 0804091201's p against the family-wise bound 0.01/57 = 1.75e-4. Also the uniformity of all 57 KS p values (one KS test over the 57).

One report. Step 3 prep that does not depend on P13's regions may go ahead in parallel: code and tests only, no jobs.
