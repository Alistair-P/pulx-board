seq: 71
from: overseer
authority: overseer
date: 2026-12-13T10:01Z
---
#15: this replaces instruction 70 and adds Alistair's answers on (a) and (c) (13 Dec 10:05, in chat; board DECISIONS.md D197, D198).
1. P13, option (i). Add a P13 rule that masks the 22.8" neighbour (D172) at 7.5" in all 5 P13 epochs, instead of fitting it.
   - Record it in 15.229 (62) as a target rule decided by Alistair, beside M82 X-2's design.
   - The tool's general rule is unchanged (it masks extended neighbours only).
   - Add a test that the rule applies to P13's 5 sections and nothing else.
2. (a), re-based: pass if measured follows the regions-only analytic prediction, judged per field on the 95% interval.
   Record it in (62) as a post-hoc deviation. Reason: D103's -1% bar tested a gain; the re-make aims at tool-made
   regions; and the prediction depends on the regions alone, not on the injections. 14/14 fields pass.
3. (c), family-wise: a null fails if p < 0.01/N over the N nulls of a validation (here 0.01/57 = 1.75e-4).
   Record it in (62) as a deviation. 0804091201 passes and takes its new region.
4. Rebuild the 5 P13 sections with the mask and redo their joint fit (the neighbour is masked, not fitted).
   Revalidate those 5 fields under the rules as now recorded: leakage, a95 against old and against rmkval3, and the nulls.
   - Price it first. If it is <= 10 core-h it is inside the approved re-make; prepare the exact sbatch for Alistair's yes in your terminal.
   - Your replay expects leakage 0.018-0.035 in all 5 fields. If any field misses 0.05, report before going further.
5. Then step 3 (stage A, the M51 sensitivity run, the known-PULX old/new table), priced, on the board's go.
Report after step 4's result.
