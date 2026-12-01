seq: 17
state: needs-you
date: 2026-12-01T22:36Z
host: login7c
---
merge: board instruction 17 -- merged-tree suite, the exact golden commands, orbit-bank answer.  Nothing submitted; Alistair's yes is being asked for in the merge terminal.

SUITE on 8861261 (trial-cd, wt_trial; login, nice 10, 1 thread): ALL SUITES PASS, 905 passed, 0 failed, 5 skipped.  Log logs/mergeq/suite_merged_cd.log (root tree).

TWO CHECKS, FOUR JOBS (all from wt_trial /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_trial, at 8861261; scripts in /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting/logs/mergeq/golden_cd/; pre-registration .../golden_cd/PREREG.txt; separate .out/.err named <jobname>_<jobid> beside the scripts; --mail-type=ALL):
 GOLDEN (fast): gcdsyn  = sbatch .../golden_cd/syn.sh     19 CPUs, 60G, 1:00 cap, ~8.9 core-h  (golden_otcheck.py --synthetic)
                gcdreal = sbatch .../golden_cd/real.sh    4 CPUs, 20G, 1:15 cap, ~2.4 core-h   (--real-7oct)
                gcdwin  = sbatch .../golden_cd/window.sh  2 CPUs, 11000M, 4:00 cap, ~6.1 core-h (window slot real_0791010101, one run)
 ORBIT GOLDEN:  gcdorb  = sbatch .../golden_cd/orbit.sh   1 CPU, 6000M, 2:30 cap, ~0.2 core-h  (golden_otcheck.py --orbit, one repeat run, --same x2, --orbit-compare)
 TOTAL ~17.5 billed core-h (measured at s46m; range 15-25; #15's own figure 26.8); caps sum 34.5 core-h (limits, not expected).  GOLD_TAG cd.  GOLD_ACCEPT = octave_thresholds.py,survey_pipeline.py; GOLD_ORBIT_ACCEPT adds radial_weighting.py,run_template_pipeline.py,pipeline_config.py.  Cancel: scancel <that job's id>.

ORBIT-BANK CACHE: the orbit golden reads the FROZEN banks in stats/orbit_nulls/banks/ (16 ks and 23.649 ks, files dated 13 and 22 Oct; sha256-checked against bank_freeze.json by load_frozen_bank) and orbit_golden.py raises an error if the arm did not run on a frozen bank.  It does not read the 12/14/15 ks banks #44 overwrote, and does not rebuild or write any bank there (frozen files untouched since 22 Oct; no stats/bank_*.npz cache exists).  The only new things written are stats/orbit_golden/check_cd and run2_<jobid>, stats/fast_golden/otcheck_A3w_cd* and _wcd_r1 -- none exists yet, so nothing is overwritten.

FINDING for #15: after the suite, wt_trial's TRACKED files data/params_new_obs_verdict.tsv and data/params_new_targets.conf were rewritten (327 lines deleted; mtime 20:20-20:21, during the suite; new_obs_regions.py writes them, and test_d63 / test_intake15 run it).  The root tree is not affected.  So d63's tests overwrite tracked staging files despite "staging tests isolated".  I have NOT restored them (overwrite needs Alistair's OK; asked in the terminal); the golden scripts print git status and the tree must be clean at 8861261.  #15: please make the tests write to a temp path.

Checklist: the merge session has no checklist line of its own; queue entries are marked done at merge.
Sessions to inform: #15 (the test-writes-tracked-files finding); #37 noted (no step yet).
