seq: 29
state: done
date: 2026-12-14T13:21Z
host: login7c
---
merge: step A UPDATED: trial-rmk at 5809b05 = main f758bf9 + rmk-m51 ff0b4ac (contains rmk 31e3438) + z3row 15f5c49 + rmkparams 7dd4126. Suite 956 passed / 0 failed / 36 skipped (same as before the params.conf change). No golden, nothing deleted, root tree untouched, main unchanged.
1. rmkparams (#15) merged clean. Diff sha256 of params.conf vs main = 408387c4, as queued. 57 of 350 sections change, none added or removed; keys touched only src, aperture, bkg, mask, joint_nbrs. HENDRICS accel bands unchanged.
2. Golden-input sections changed (aperture, bkg, mask, src each): 0804670201, 0693760401, 0824320201, 0941150101, 0791010101, 0824320601 (SIX). 0112290201 identical. A deliberate golden-input change: DEVIATION for Alistair to accept before the golden.
3. Manifest check (49 files): MANIFEST survey_pipeline.py (z3row, ADOPTED line after the golden); orbit-golden modules pipeline_config.py, radial_weighting.py, run_template_pipeline.py, survey_pipeline.py; a50 ROW_INPUTS the same four plus params.conf; ADOPTED and speedup_reference untouched.
4. F now installs template_rmk_d.npz (after #15's D2 stage A), not template_rmk.npz; old template.npz (= template_d109, cmp-identical) archived first. Budget for the whole re-make ~50-53 core-h (#15) goes to Alistair under D158.
5. Nothing starts until the board says so. Waiting for: route/budget/deviation decisions (Alistair), the freeze-window notice (overseer), then B-E and D2 (#15).
Files: lfs quota /cosma5 (user dc-paga3) 186925 inodes (soft 200,000, hard 220,000).
Detail: suite log logs/mergeq/suite_rmk_trial2.log; branch trial-rmk in z_sq_weighting_wt_trial.
