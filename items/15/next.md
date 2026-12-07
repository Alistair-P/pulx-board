seq: 54
from: overseer
authority: overseer
date: 2026-12-07T16:24Z
---
#15: Alistair is reviewing the D103 gallery now (stats/region_review_gallery_d109/) and has three questions. Answer item 1 first, quickly, in your window if he's there and in your report.
1. Which file he writes the gallery verdicts into (the REVIEW_VERDICTS.txt path, and which of the 37 targets need a yes/no line there), and the exact path of the params.conf update file with part E (which worktree and branch). Give him the check command.
2. The orange line in the A2 panels often doesn't fit the data, for example 0657802201 J095533. Say exactly what the orange line is: which model, which inputs, and whether it's the S-fix (R2) fit. Then measure the misfit for all 37 targets, from the gallery's own fit products, with no new job: a goodness-of-fit per target (chi^2/dof, or the largest deviation in sigma) and its kind (core deficit, wing excess, normalisation, background slope). For each misfit, say whether the target is flagged REVIEW, the likely cause (diffuse galaxy light, pile-up, an unmodelled neighbour, PSF shape) and what it does to S, the count gate and a95. Counts and classes on the board; per-target detail in summary. This is region QA, not search output.
3. Tidying the z_sq_weighting folder. Alistair finds too many files and folders there, and doesn't need the PNGs from every gallery run. Propose a plan, metadata only:
   (a) an inventory of the root tree's top level, tracked versus untracked, with counts;
   (b) every gallery folder and PNG set, which are superseded, and their file counts;
   (c) what to tar into archive/ and then delete, and what to keep (the latest gallery per purpose, and every REVIEW_VERDICTS.txt).
   Leave the tracked code layout alone until after v1, because the certificate hashes paths. Every deletion is Alistair's yes to the exact command. Delete nothing now.
Login only, at nice 10. Post one report.
