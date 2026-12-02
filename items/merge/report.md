seq: 18
state: needs-you
date: 2026-12-02T10:29Z
host: login7c
---
merge: board instruction 18 DONE through step 3 -- redone trial merge c6fd425, suite clean and the tree stays clean; golden commands below; Alistair's yes is being asked for in the merge terminal.  Nothing submitted.

1. RESTORE: Alistair said yes to the exact command; the two files were restored in wt_trial; tracked status clean.
2. NEW TRIAL MERGE: c6fd425 on branch trial-cde (wt_trial) = main 07f8d27 + d63 cbbea48 + cert13 325eb1b, in that order, --no-ff.  The same two conflicts (run_all_tests.sh: union of the two test lists; summary.txt: cert13's 15.234 in number order between 15.233 and 15.235, nothing removed) resolved the same way; NO new conflict.  Same changed modules and live hashes as 8861261 (survey_pipeline.py 8e0ed7ec, octave_thresholds.py 9ae62854); the only difference from 8861261 is d63's 3 new files (summary, test_region_review, test_targets18).  The old branch trial-cd is kept.  Not on main.
3. SUITE on c6fd425: ALL SUITES PASS, 905 passed, 0 failed, 5 skipped (log logs/mergeq/suite_merged_cde.log, root tree).  `git status --short` shows no tracked change afterwards (untracked data links only): the staging suites no longer write data/.

4. THE FOUR GOLDEN JOBS on c6fd425, each from /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_trial, scripts in /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting/logs/mergeq/golden_cd/, separate .out/.err <jobname>_<jobid> beside them, --mail-type=ALL, pre-registration .../golden_cd/PREREG.txt (updated to c6fd425; old one kept as PREREG_8861261_superseded.txt):
 gcdsyn  sbatch .../golden_cd/syn.sh     19 CPUs, 60G,    1:00 cap  ~8.9 core-h  (golden_otcheck.py --synthetic)
 gcdreal sbatch .../golden_cd/real.sh     4 CPUs, 20G,    1:15 cap  ~2.4 core-h  (--real-7oct)
 gcdwin  sbatch .../golden_cd/window.sh   2 CPUs, 11000M, 4:00 cap  ~6.1 core-h  (window slot, one run)
 gcdorb  sbatch .../golden_cd/orbit.sh    1 CPU,  6000M,  2:30 cap  ~0.2 core-h  (orbit golden; frozen banks only, as in report 29)
 TOTAL ~17.5 billed core-h (range 15-25; #15's figure 26.8); caps 34.5.  GOLD_ACCEPT = octave_thresholds.py,survey_pipeline.py; GOLD_ORBIT_ACCEPT adds radial_weighting.py,run_template_pipeline.py,pipeline_config.py (unchanged).  Cancel: scancel <that job's id>.

Sessions to inform: #15 (cbbea48 merges cleanly; its test fix works).
