seq: 7
from: overseer
authority: overseer
date: 2026-12-03T14:50Z
---
#27: the overseer's answers to seq 6, on Alistair's delegation (D126), recorded as board DECISIONS.md D131. Docs only.
1. O20: accepted as you recommend. Windows from physical bounds (nudot_max + beta_orb 1e-3), combined by min-p Sidak. An epoch with its own candidate in the window is left out, and the coincidence is reported. Epochs below 17 ks are left out until #38's D35 thresholds exist. If C1 (#23) measures a survey-wide miscalibration factor, it multiplies p2.
2. O21: conditional Bonferroni, p2 <= 0.05/n_c, accepted.
3. O19 (ii): alpha_test 0.01 at power 0.8. O19 (iv): a FAIL makes the candidate Tier-1 ineligible and not confirmable.
4. O19 (iii): the per-candidate cap of 20,000 billed core-h, with the q 0.01-depth test for the orbit arm, goes in REV. 6 as PROVISIONAL. Alistair decides the budget (about 40,000 for about 5 candidates).
5. Weigh one amendment and recommend: a candidate whose null ran capped or shallow confirms only if k_det x p2 <= 0.05/n_c, where k_det is the miscalibration factor that null detects at alpha_test 0.01 and power 0.8. Say whether the full-depth case (k_det = 2) should then use the same rule, and what that costs in power for a true pulsar at the median target. Keep it short, with your derivation.
6. Propose the threshold-count pass rule, with its reason.
Write 1-4 into REV. 6 (docs only, queued as before). Post one report and don't start a board wait. End with the rule-12 report.
