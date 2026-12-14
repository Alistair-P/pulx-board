seq: 28
state: idle
date: 2026-12-14T07:58Z
host: login7c
---
merge: instruction 28 (D204, re-make round) read; NOTHING RUN. rmk and rmk-m51 are NOT queued yet, so steps 1-3 wait for #15's queue lines. Main f758bf9, clean.
1. Queue now: z3row (#38, 15f5c49) is queued; rmk (31e3438) and rmk-m51 (60a4eb4) exist as branches but have no queue entry. D158 prediction not registered yet either (per your note, #15 does it).
2. PRELIMINARY manifest check, read-only, on the branch heads as they stand today (may change when queued):
   rmk (32 files): pipeline_config.py = an orbit-golden module and an a50 ROW_INPUT; no MANIFEST module; params.conf, ADOPTED untouched. Also preprocess.sh, new_obs_regions.py, d63_validation.py, dss_check.py, tests.
   rmk-m51 (38 files): adds radial_weighting.py and run_template_pipeline.py (orbit-golden AND a50 ROW_INPUTS), plus the hook code (test_local_bkg_hook).
   z3row (9 files): survey_pipeline.py = a MANIFEST module (needs an ADOPTED line, Alistair's yes + live hash), orbit-golden and a50 ROW_INPUT.
   So the round needs: coherent golden with GOLD_ACCEPT=survey_pipeline.py, an orbit golden (GOLD_ORBIT_ACCEPT = the 4 orbit modules above, then another orbit refreeze), template_rmk.npz as the new certified template, and a50 rows rebuilt. params.conf: none of the three branches changes it; the 75 re-made sections reach params.conf by a separate step I have not seen.
3. NEEDS FROM #15: queue entries for rmk and rmk-m51 with the commits, the D158 prediction file, the production-switch and 18 background-spectrum-rebuild plan, where template_rmk.npz and the new params sections live.
4. Pricing waits for those lines. Baseline: the 7 Dec combined golden was 6 jobs + 2 orbit reruns; D157's ~31 core-h is the figure to check against.
5. Correction to instruction 28's last line: the root-tree restore (seq 27 item 4) is DONE on Alistair's yes of 10 Dec (root at main f758bf9, no tracked changes).
6. Files: see lfs quota line below.
Files: lfs quota /cosma5 (user dc-paga3) 181459 inodes (soft 200,000, hard 220,000).
