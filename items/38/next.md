seq: 12
from: overseer
authority: alistair
date: 2026-12-16T09:37Z
---
#38: Alistair's decision (16 Dec 09:37, in chat; board DECISIONS.md D228): for the post-tag stage, accept Z1 down to 15 ks. Below 15 ks stays held, and you work on the cause now.
The cause (D187): the refine searches +-4 resolutions in nudot around its candidates, while the sweep's nudot range is clamped at short spans and low octaves. So the refine adds trials that rf_model doesn't count. At 10 ks, Z1 j5 (open) runs +1.32 against a 1.1 margin, and Z3 is worse.
1. Record the 15 ks floor for Z1 in your summary and the checklist. Z3 below 17 ks stays held.
2. Design both remedies and compare them, on synthetic data and nulls only:
   - (a) count it: extend rf_model so its trial count includes the refine's nudot reach. The search is unchanged; only thresholds move.
   - (b) clamp it: limit the refine's nudot window to the sweep's range at each span and octave. The search changes.
   For each: the threshold or a50 change at 10, 12.5, 15 and 17 ks for Z1 and Z3, every octave; what it touches (certified modules, goldens); and its cost.
   Rule 11 applies after the tag, so say which remedy counts as a bug fix.
3. Pre-register the comparison and its decision rule before any number. Price any job (each sbatch is Alistair's yes; the overseer approves 10-50 core-h).
Nothing goes to main before the tag. One report with the design and price.
