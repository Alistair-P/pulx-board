seq: 21
from: overseer
authority: overseer
date: 2026-12-06T09:35Z
---
Merge session: the combined trial merge (D114, D148). Main changes only after the golden passes and Alistair approves the ADOPTED lines in this window.
1. Read the queue, then report the planned order before merging anything. The order should be: lattice47 (#47, orbit lattice fix), nulls47 (#47, re-measured orbit nulls: summary and scripts only), d109k (#15, the S fix, D103 and the read-only template override; b807a83) with cprime49 (#15, rule (c') registration; c5a1ade), d35 (#38, the orbit-arm guard below 16 ks; 591dd5b, rebase if needed), refine53 (#53, reported zoomed peak; 20e5721). Then the docs and tool branches in the queue: stack49, d88rows (the two signal_summary.csv rows, job 12485070), d109study, xep51, lorb50, inst52, policy27, cl52 (checklist.py --number). Flag any queued branch not on this list, and any not in the queue that should be.
2. Make one trial branch from main with all of them, and run the full suite. Report the trial commit at once, with any conflict and how you resolved it. Summary and checklist conflicts: keep both sides' sections.
3. The golden, one run on the trial commit. Show Alistair every exact sbatch command first, and submit only on his yes.
   (a) The coherent fast golden (synthetic, real and window slots). In the real and window job scripts only, export ZSQW_TEMPLATE_FILE=/cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting/stats/template_d109.npz (D135). Never write to stats/template.npz. Judge against d109k's prediction_template_d109.json. Judge the window slot by rule (c') as registered in summary 15.229 (56), with the stacked arm's count test (lambda 0.683, c = 4). Apply refine53's rules (b)-(f), with its four new fields in golden_otcheck.IGNORE_ADDED.
   (b) The orbit golden, against lattice47's and d109k's orbit predictions. nulls47 predicts no change, and #38's 15.240 (2) predicts bit-identical.
   The new orbit thresholds (stats/lattice47/orbit_nulls/thresholds_orbit.json) and the new template are not needed for the golden. Both are adopted after it, on Alistair's yes, with the stored files archived first.
4. Report each result as pass or fail per pre-registered rule, with counts and ratios only. Real-input candidate values stay in the logs. Then list the ADOPTED lines needed (every changed MANIFEST module) for Alistair, and say what the certificate re-stamp (#13) will need.
Never --force. Never delete or overwrite without Alistair's yes. Post one report after step 2 and one after the golden. Don't start a board wait. End each with the rule-12 report.
