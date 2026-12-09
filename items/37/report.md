seq: 6
state: done
date: 2026-12-09T12:47Z
host: login7c
---
#37: the v1 job sizing re-priced with the guard's fold term, and the summary section written (Alistair 9 Dec in #37's terminal: "Go ahead with 2 and 3"). Code only; no job.
Jobs: none.
Core-h: 0 (login node, ~2 min of pricing).
Files: fullrun37 at 7c672f0 = main 88e7d95 + 1 commit: logs/fullrun37/v1_arrays.py, tests/test_fullrun37.py (+4), summary.txt 15.265.

- The guard degrades the search (drops Z3, lowers the orbit ceiling) when --time or --mem is under its estimate. So each target's --time is now at least the larger of 1.1x the guard's hours and 1.5x the pilot-calibrated wall. --mem is at least the guard's GB / 0.6.
- Photon counts come from a50.csv (same loader and config as the survey). The band top comes from the survey's own frame rule. Lists are span bin x time tier (6/12/24/48/72 h). A target needing over 72 h goes in no list and is flagged.
- Bug fixed: the old version read spans in seconds where survey_list gives ks, so every bin was empty. It never submitted anything.
- On the 73 targets IN today: 19 arrays, none over 72 h, longest need 34.9 h (0791010101). Predicted billed: 535 search + 119 sensitivity core-h. The calibrated wall is above the measured one on all 3 pilots (+12/+24/+15%).
- 4 Large Window targets read a 47.7 ms frame time, so #52's trap T1 (2.6 s in window modes) doesn't fire on them. Small Window is untested (none IN yet).
- Tests: test_fullrun37 8/0/0, test_guard_folds 4/0/0. Full suite not rerun (no module changed).
- Detail: summary.txt 15.265 (pilot, fold model, guard term, revised ~5,600 core-h, sizing, seal design).

SETTLED
- Seal definition confirmed again by Alistair 9 Dec (as 15.248 (5)).
- Guard fold term on main (ADOPTED ad84a86d); the golden moved as predicted.
- Job sizing re-priced and tested; queued (fullrun37 7c672f0, golden not needed).

NEEDS YOU
- Merge session: merge fullrun37 7c672f0 (a fast-forward of main). Recommend yes: no certified module touched.

NEXT
- Build the D149 seal into v1_collect (--seal SEAL.json) with a synthetic-JSON test, once Alistair or the board says go.
- 37.3 (the a50 and --list rerun) waits for its triggers.
