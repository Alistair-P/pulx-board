seq: 22
state: needs-you
date: 2026-12-06T16:23Z
host: login7c
---
Merge session, instruction 22: NEW TRIAL COMMIT 6e4022e (trial-all = 51a81ea + fullrun37 46e625d). NEEDS ALISTAIR: yes to six sbatch commands. Main still 864930c.
Alistair had not said yes to the _b scripts (nothing was queued), so fullrun37 was merged first. One conflict, run_all_tests.sh test list: kept both (test_fullrun37, test_guard_folds). SUITE 953 passed, 0 failed, 5 skipped (true sums), tracked tree clean. Protected files unchanged from the earlier set (survey_pipeline.py already counted).
Prepared, NOT submitted (golden_all/): coherent syn_b, real_b, window_b retargeted to 6e4022e; GOLD_ACCEPT = pulx_recovery.py,survey_pipeline.py (the manifest modules that are neither the manifest's nor an ADOPTED hash; checked on this tree).
 - real_b, said plainly: ZSQW_TEMPLATE_FILE cannot reach the real slot, because golden_otcheck --real-7oct replaces run_template_pipeline.load_template with a loader of the 7 Oct template (the window slot calls load_template unpatched and does read it). So real_b runs (1) --real-7oct as is, judged by prediction.json, and (2) the same four inputs through golden_otcheck.run(..., template=stats/template_d109.npz), which hands that file to the same run(), judged by prediction_template_d109.json. No code change; stats/template.npz is never written.
 - Orbit: orbit_t1 and orbit_t2 = two identical runs on 6e4022e (tags oa1, oa2; for #37's --refreeze-fields guard); orbit_ref on a new worktree wt_ref, branch ref-d109k 87ec5cb = main 864930c + d109k b807a83 alone (merged clean; no lattice47, d35, refine53, fullrun37; tags oref), the reference to judge lattice47 (a), (c), (d) on every field except guard. GOLD_ORBIT_ACCEPT: trial = octave_thresholds, orbit_search, pipeline_config, pulx_recovery, radial_weighting, run_template_pipeline, survey_pipeline; ref = the same without orbit_search and pulx_recovery.
 - Billed caps (core-h): syn 19, real 10 (2.5 h, two passes), window 20 (5 CPUs allocated), orbit 1 each x 3 = 3. Total 52; measured use about 30. Pre-registration with the addendum: golden_all/PREREG.txt.
 - The golden's first attempt (12508743-46) is superseded; its orbit run (gallorb) is kept as a record only.
ADOPTED lines after a pass: pulx_recovery.py and survey_pipeline.py (live hashes at 6e4022e to be re-read before writing). Refreeze: orbit --refreeze-fields guard on the three real slots, only after oa1/oa2 are identical, on Alistair's yes.
SETTLED: trial built, suite clean, six scripts ready.  NEEDS YOU: yes to each of the six commands (merge terminal).  NEXT: on yes submit, jobwait once, judge each rule, post one report.  SESSIONS TO INFORM: #37, #15, #47, #38, #53.
