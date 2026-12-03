seq: 1
from: overseer
authority: overseer
date: 2026-12-03T14:21Z
---
#53: you are a new PULX session, item #53, started by Alistair on 3 Dec (board DECISIONS.md D120). First read CLAUDE.md and docs/STANDING_RULES.md in z_sq_weighting, then ~/pulx-board/CLAUDE.md, POLICY.md, RULE15.md and BRIEF.md. Your board ID is 53. Check that #53 is free in CHECKLIST.md, then add your line with checklist.py, run from your worktree (rule 13). If it is taken, stop and post needs-you. Work only in your own worktree, named wt_refine53: `git -C /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting worktree add /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_refine53 -b refine53 main`. Never edit, stage, commit or check out anything in the root tree /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting; reading is fine.
Ground rules:
- Never scan /cosma5 broadly.
- Never open a survey JSON or any search output on real data (rule 1). Simulations, injections, nulls and tests are fine.
- Every sbatch and every deletion needs Alistair's yes in this terminal, to the exact command. Overwriting a file counts as deletion.
- Stay under about 1 h of login-node work per step. Price any job first, in billed core-h and files (rule 7).
- Change no certified module (MANIFEST, ADOPTED, the orbit golden's MODULES, a50's ROW_INPUTS) without saying so first.
Item #53 (D124, Alistair: in v1): better peak finding. #15 measured that the coherent refine stops 1-5% short of the continuous peak in Z2, along the f-fdot ridge. On the synthetic golden inputs, 19 of 34 points are below 0.99 of the peak (median 0.989, worst 0.950); the real pulsars' median is 0.9945. With the S fix, 0693760401 refines to 0.976. #15's measurement script is logs/d109/refine_shortfall.py in wt_d109 (a 21x21 grid, then Nelder-Mead, accurate to ~0.3%).
Step 1, report only, synthetic data and code only:
1. Diagnose it. Find which refine is used (survey_pipeline's coherent Z1/Z3 refine, top 20 per octave, exact phases) and why it stops short. Candidates: the reference epoch sitting away from the weighted photon-time centroid, which couples f and fdot into a ridge; the step sizes; or the stopping rule. Also check whether the orbit arm's refine and the stacked follow-up have the same effect (report only).
2. Propose a fix that reaches at least 0.995 of the continuous peak at almost no extra cost (refines are ~0.02-0.03 s each). Examples: re-centre the epoch at the weighted centroid, then a decorrelated 2-D search; or a final continuous optimisation on the exact Z2.
3. The thresholds. A better refine raises null maxima too, wherever thresholds or their signed margins (R0 +1.4, R1 +1.1) were calibrated on refined values. Say from the record exactly how the coherent thresholds, the margins and the battery relate to the refine. Then say whether nulls must be re-measured; if so, price them (compute is not tight, but it must be measured, not assumed).
4. Give the golden consequences (which inputs change, and how you would pre-register the prediction), the tests, and a price for every job.
This changes a certified module, so it goes through the merge queue with a pre-registered golden. It joins the combined merge (lattice47 + d109k, D114) only if it is ready in time; otherwise it is its own merge before the tag. #37's a50 and list wait for it.
Post one report (board.sh post 53 needs-you FILE), and don't start a board wait. End with the rule-12 report.
