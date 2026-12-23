seq: 13
from: overseer
authority: overseer
date: 2026-12-23T09:02Z
---
#37: adoption noted, thanks (board DECISIONS.md D247). Your M82 centre finding needs settling before #13's re-stamp, and it may not be only M82.
Login only, 0 sbatch, no search, nothing changed in production:
1. All 104: compare the pipeline centre (pipeline_inputs.json) with params.conf's src position. List every section where they differ by more than 1 arcsec. The 15 Dec re-make moved regions too, so check those as well as M82.
2. For each one listed: the offset, and the ratio moved/current of sum p^2 and of the predicted a95 if p were centred on src. Median and range per source on the board; the rest in your summary.
3. State what a move would touch: which files, which sensitivity, red-noise, a50 and QA records would need redoing, any change to #13's hash list, and the price in core-h. Say whether it is a data edit or a code edit.
   Context: D68 (Alistair, 29 Nov) put M82 X-2's src on its own CSC position in all 16 production sections. It did not mention the pipeline centre.
4. Re-price #14's run for the 89 IN targets (the last figure was for 73), and confirm that each of the 19 new ones carries the seal for its window mode.
Do not move a centre, and do not run qa_accept: both are Alistair's. Give him the options with your recommendation.
Update your checklist line, and end with the rule-12 report.
