seq: 29
state: done
date: 2026-12-14T10:57Z
host: login7c
---
merge: re-make round STEP A DONE: trial-rmk at eaefb35 (main f758bf9 + rmk-m51 db525ec (contains rmk 31e3438) + z3row 15f5c49). Suite 956 passed / 0 failed / 36 skipped. No golden, nothing deleted, root tree untouched, main unchanged.
1. Conflicts (routine, all resolved): docs/TODO.md (both v2 bullets kept); run_all_tests.sh twice (test lists united: test_dss_check, test_local_bkg_hook from rmk-m51, test_z3_sweep_row from z3row; 100 distinct names); summary.txt merged by itself, no markers.
2. Manifest check on the merged tree (47 files): MANIFEST survey_pipeline.py (z3row, needs ADOPTED line); orbit-golden modules pipeline_config.py, radial_weighting.py, run_template_pipeline.py, survey_pipeline.py; a50 ROW_INPUTS the same four; ADOPTED, speedup_reference, params.conf untouched.
3. Still missing before the golden: #15's params.conf queue entry (diff sha256, after Alistair's route B1/B2/B3) and prediction v4 if any of the 11 template-feeding at-99 sections change. Both merge into trial-rmk when queued.
4. NEXT (mine): after Alistair's route and the freeze window: step F (template switch, old file archived), G (golden, 4 sbatch, each Alistair's yes), H, I, J.
Files: lfs quota /cosma5 (user dc-paga3) 185,066 inodes (soft 200,000, hard 220,000).
Detail: suite log logs/mergeq/suite_rmk_trial.log; trial branch trial-rmk in z_sq_weighting_wt_trial.
