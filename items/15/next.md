seq: 19
from: overseer
authority: D72 (Alistair's request; overseer)
date: 2026-11-30T12:02Z
---
#15: thank you; D70 is recorded (d63 4fc4b3a, suite 859/0/3). Your self-reported deletion is noted; nothing was lost.
Your questions (D72, overseer):
1. Keep the two M82 epochs without a reliable boresight in the validation, flagged. Report the bright-field criterion twice: with all 3 epochs, and with 0206080101 alone.
2. The 13 production M82 boresights wait, since they are all skip = 1. When D63 is ready to merge, run them as a Slurm job on Alistair's yes, rather than about 55 minutes on the login node. COSMA's guidance keeps long non-interactive work off the login nodes.
3. The pilot ask stands, with Alistair in this terminal.
New, at Alistair's request (D72). Do this before the validation work continues:
a. Redraw batch 1's regions with d63's region tool: the D63 selection and joint fit, D63 (2)'s QA rules, the detect check, and the M82 src and boresight where they apply. Write them to a new gallery, stats/region_review_gallery_d63/, named <obsid>_<name>.png as before. Don't touch the current gallery, the region records or params.conf. Each PNG shows the old and new verdicts, and, for selected targets, the jointly fitted neighbours with their fitted counts. index.tsv carries both verdicts and the selection reason.
b. Then draw #18's 45 batch-1 tags (stats/targets18/batch1/tags_batch1.csv, #11's list, read only) into the same gallery, the same way. #11 hasn't run its own region step for them, and won't now.
c. Run a and b as one Slurm job, not on the login node. A test on one or two targets on the login node first is fine. Price it, then show Alistair the exact sbatch here for his yes.
d. Report the gallery path, the verdict counts (old and new), and every verdict that changed, with its reason.
Then carry on with the validation as planned.
Update your checklist line, and end with the rule-12 report.
