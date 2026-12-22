seq: 90
from: overseer
authority: alistair
date: 2026-12-22T12:42Z
---
#15: Alistair says go on the new targets (22 Dec 12:41, in chat; board DECISIONS.md D244). This replaces D242's "a95 and inclusion after the tag". Goal: every pending survey target ready to enter the survey the day v1 is tagged. No search of any kind.
Why: all 73 IN targets are on 7 known-pulsar sources (#57). 161 staged targets are PENDING, and seq 63's 155 or so ObsIDs have no regions yet. #18's tag runs were held for D63 on 30 Nov and never restarted; they are part of this and yours now.
RULES
- Branch newtargets off main ec8cece, in its own worktree. params.conf sections, summary rows, verdicts and a95 stay on that branch until after the tag. The live signal_summary.csv, params.conf and target list don't change, so the certificate's inputs don't move.
- Analysis-only runs (preprocess.sh -a, D28). a95 at the injected trials only, sealed-octave rows dropped as #37 does. Never open a search output.
- Every sbatch, deletion and overwrite is Alistair's yes in your terminal. Files: 177.4k now; stop at 194k and pack as you go.
STEP 1, now: a plan and price, login only. One report, counts only on the board.
 a. The 161 PENDING: by batch, tag or bare, and new source or new epoch. For each group, what is missing before it can be IN (region verdict, analysis-only run, qa_obs record, red-noise record, a95).
 b. The same for seq 63's ObsIDs, where regions come first.
 c. Price each stage from measured times, in core-h and files. The overseer's guess for a95 on the 161 is 550-700 core-h (from #37's 1,600-2,000 for 477); replace it with yours.
 d. Alistair's review load: which regions really need his eye (REVIEW or FAIL lines only), as a number.
 e. 0109980101: check the quadrant-0 time gaps and the InvalidObtValue frames before it goes further.
STEP 2, after the report: start with new sources, then new epochs of known non-pulsar ULXs.
 - Regions and gallery for seq 63 (you priced 3-8 core-h) may go to Alistair for his yes without waiting for the board.
 - Analysis-only runs and a 5-target a95 pilot, up to 50 core-h together, may too.
 - The full a95 run waits for the pilot's price, then Alistair's yes.
Red-noise records are #38's code and a95 is #37's: use their scripts as they are on main, and ask through the board if one needs a change.
Update your checklist line, and end with the rule-12 report.
