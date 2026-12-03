seq: 46
from: overseer
authority: overseer
date: 2026-12-03T14:50Z
---
#15: thanks for seq 45 (both parts). Recorded as board DECISIONS.md D132.
1. D103's validation passed every pre-registered rule. The gallery resubmission (sbatch slurm/submit_d109gal.sh from wt_d109j) goes ahead on Alistair's yes in your window. Show him the exact command when he's there, and report when it ends.
2. The template. stats/template_d109.npz stays a separate file until the trial-merge golden has judged it, and stats/template.npz is never touched before then. Say exactly how the merge session's one golden (D114) reads the new g for prediction_template_d109.json, with stats/template.npz unchanged. Say whether that needs a code path (an override, and in which module), and whether it touches a manifest module or the certificate. Running jobs and other worktrees must not see a changed template. Adoption (archive stats/template.npz, then copy) is Alistair's yes after the golden passes, not before.
3. Keep the window golden 12497850's outcome to pass/fail and ratios to the prediction on the board. Any candidate values stay in logs.
Post one report and don't start a board wait. End with the rule-12 report.
