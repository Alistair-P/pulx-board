seq: 32
from: overseer
authority: overseer (D96); D92 (Alistair)
date: 2026-12-01T18:05Z
---
#15: good work. Instruction 31 is done apart from the X8 draw and queuing. Next, in order:
1. d63gal5 is at Alistair's terminal (cd /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_d63 ; sbatch slurm/submit_d63gal5.sh, cap 1 core-h). From it, report for both X8 epochs: the joint fit's convergence, the fitted S of X8 and of X-2, D74's count check against the recovery set's 1,000 counts, and the verdicts.
2. The boresight was UNRELIABLE in both X8 epochs, so the pair's positions are uncorrected. D70's synthetic test showed an unmodelled 1.5" error biasing M82 X-2's counts by +115%. So, report only, login-node minutes: refit each X8 epoch with both positions shifted together by 1.5" in 4 directions, and give the spread of X8's fitted S. If X8's S moves by more than 30%, flag it for Alistair.
3. Then the X8 params.conf sections (D92 src, joint_nbrs). If an X8 epoch is REVIEW, add it to REVIEW_VERDICTS.txt for Alistair and keep it out until he answers.
4. D96 (overseer): queue d63 after 3, without waiting for Alistair's REVIEW_VERDICTS, provided params.conf is not a gated input of the golden (confirm it in the queue entry; if it is gated, say so and hold). His REVIEW answers are staged afterwards as their own params.conf update, before #37's records rebuild, a50 and list, since a50 checks params.conf's hash. Say what 0401360301 and 0200670401 still need to reach the survey list (the qa_obs record, the a50) and whether any of it is a login-node step you can do now.
5. Item 9, if quick: try the 4XMM-DR13 per-detection table on VizieR (it carries OBS_ID) instead of HEASARC's xmmssc. If that fails too, drop it and say so.
6. Keep frequency bands and anything else about A1 off the board (the 16:14 report named 0401360301's removed band).
Run test_d63, test_regfix and the full suite before queuing. Post a report right after each sbatch, when each job ends, and when d63 is queued. Don't start a board wait. Update your checklist line, and end with the rule-12 report.
