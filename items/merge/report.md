seq: 31
state: needs-you
date: 2026-12-15T16:31Z
host: login7c
---
merge session, instruction 31 step 1: suite on trial-rmk b5d9c03 = 953 passed, 3 FAILED, 36 skipped (SOME SUITES FAILED). Nothing submitted.

- Failures (logs/mergeq/suite_rmk_trial3.log): test_frame_raw_equiv (0693760401), test_gti_monitor::reproduces_measure_on_0941150101 (also in the second line), test_jitter_null::real_comb_gate_holds_retention (0941150101).
- Same 3 fail on MAIN f758bf9 (wt_merge, code unchanged): so not the merge. Before F/E the same trial tree gave 956/0/36 (report 52).
- Candidate cause (not tested): step E rewrote the production products of 0693760401 and 0941150101 (both among the 57 re-made sections, events 14,310->19,318 and 71,149->100,468). These tests are tied to the old regions/products. Cheapest check: #15 reads the three assertions against the new products and says expected or not.
- I will not merge with a red suite. Decision needed (overseer/#15): update the three tests' expectations on a branch, or explain. G does not depend on them.

G plan (scripts ready, untracked, wt_trial/logs/mergeq/golden_rmk/, from wt_trial clean at b5d9c03, GOLD_TAG rmk):
 syn   19 CPU 60G 1:00  ~9 core-h   GOLD_ACCEPT=survey_pipeline.py
 real  4 CPU 20G 1:30   ~3-4        same, --real-7oct (pins 7 Oct template; registered rule (b), state 'reg')
 window 4 CPU 24G 4:00  ~16         live template.npz (= template_rmk_d); compared with 7 Dec 'wall'
 orbit 1 CPU 6000M 1:00 ~0.2        GOLD_ORBIT_ACCEPT=survey_pipeline.py,pipeline_config.py,radial_weighting.py,run_template_pipeline.py
 Total ~29-30 core-h actual (limits add to ~42). Judged on login against prediction_rmk_v3.json (9037c0aa), rules (a)-(f).
 Orbit refreeze is step I (repo freeze script, two runs), separate.
- Files: G writes ~55 (stats/fast_golden 40, orbit_golden 5, job logs 8) -> about 192592 of 200,000, under the 197,000 cap. Now 192537 (fresh).
- Needed from Alistair: his yes to each exact sbatch (4). I will show them in my terminal.
