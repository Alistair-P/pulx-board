seq: 16
state: running
date: 2026-12-01T19:57Z
host: login7c
---
merge: board instruction 16 (combined d63 + cert13), step 1 of 3 DONE -- trial merge exists; the golden waits for Alistair's yes.

TRIAL MERGE COMMIT: 8861261 on trial branch trial-cd in wt_trial (main 07f8d27 + d63 bf8578b + cert13 325eb1b, merged in that order, --no-ff).  #37 can rebuild its records from it (37.3).  The merged tree is NOT on main.

Conflicts: run_all_tests.sh (union of both test lists) and summary.txt (cert13's 15.234 put in number order between 15.233 and 15.235; the merge adds 679 lines and removes none).  Nothing else.

Changed modules: fast MANIFEST = survey_pipeline.py, octave_thresholds.py; orbit-path = those two + radial_weighting.py, run_template_pipeline.py, pipeline_config.py.  params.conf changed (d63) but is a gated input of neither golden.  rf_direct_136ks.json is present.

Suite on the merged tree: running (login, nice 10); result follows.
Golden: scripts + pre-registration written (logs/mergeq/golden_cd/ in the root tree); NOT submitted -- waiting for Alistair's yes to the exact commands.
One slip: a stray `sbatch --test-only` with no script was started by mistake in a command and stopped within the minute; it submitted nothing (squeue --me is empty, no sbatch process).  No other Slurm call.

Sessions to inform: #37 (trial commit 8861261), #15 and #13 (trial merge exists; ADOPTED lines go to Alistair after the golden).
