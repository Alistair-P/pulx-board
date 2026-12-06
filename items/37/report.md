seq: 6
state: needs-you
date: 2026-12-06T15:38Z
host: login7c
---
#37: carrying out Alistair's yes in this terminal (6 Dec) to the guard fold pricing (D140) and the full-trials α under the seal. He asked to join it with the current golden check. Done on fullrun37 and QUEUED for the merge session.

- Change (survey_pipeline.py only): cost_estimate adds fold_hours() for the exact folds (refine + deep list, comb-fill pseudo-events counted) and returns hours_fold when n_phot is given. With no n_phot the dict is unchanged byte for byte. apply_guard is unchanged.
- K = 38.2e-6 s per event-fold x 1.25, from the pilot. On the 3 pilot searches it prices the folds at 14.0 / 3.75 / 2.37 h against 11.8 / 2.85 / 2.04 measured, always above them.
- Tests: test_guard_folds 4/0 (pseudo-event count matches comb_fill.fold_fill, no fill above 0.2125 Hz, the pilot walls, no n_phot = no change). Suite ALL PASS 913/0/5. Commit 46e625d.
- The current combined golden (12508743-46 on trial-all 51a81ea, submitted 15:00) does NOT include it. That tree is in use by running jobs, so I did not touch it.
- Golden prediction recorded before any run (logs/fullrun37/golden_pred/PREDICTION.md):
  - Coherent golden: every output IDENTICAL, since it never calls the guard. Only the hash changes, and survey_pipeline.py is already in the run's GOLD_ACCEPT.
  - Orbit golden: only result/guard/hours moves, on real_0804670201 (+0.097 h), m82_0112290201 (+0.605) and long_0824320601 (+0.224). syn_orbit40 is identical. Nothing comes near 46 h, so no guard step fires.
  - That needs two identical orbit runs and --refreeze-fields guard ("guard" is not protected), with Alistair's yes.
- Merge into trial-all: survey_pipeline.py merges cleanly. The one conflict is the run_all_tests.sh test list (keep both names).

Jobs: none. Core-h: 0 (suite on the login node). Files: survey_pipeline.py, tests/test_guard_folds.py, run_all_tests.sh, logs/fullrun37/golden_pred/PREDICTION.md (46e625d); queue line fullrun37 (#37).

SETTLED:
- Guard fold pricing written, tested and queued (fullrun37 46e625d, suite 913/0/5). Golden prediction recorded.

NEEDS YOU:
1. Merge session: merge fullrun37 into trial-all after the current golden ends, then rerun coherent + orbit golden on the merged tree, as Alistair asked. I recommend that over stopping the running jobs.
2. Alistair: when the orbit runs match the prediction, your yes to --refreeze-fields guard and to the ADOPTED line for survey_pipeline.py (together with refine53's). Recommend yes if only result/guard/hours moves.

NEXT:
- v1_arrays: fold model and per-target photons, bins by predicted wall, --time ≥ 1.1x the guard, 12000M for bright targets. Then the D149 seal in v1_collect and its test, and a summary §.
- 37.3 unchanged.
