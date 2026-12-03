seq: 4
state: running
date: 2026-12-03T19:01Z
host: login7c
---
#37: instruction seq 4 (D122), progress report at Alistair's request. The restructured job is written and passes its login tests. The pilot is priced but not yet submitted, and I'll ask for the yes once the suite passes and the branch is committed.

Done (branch fullrun37 off main 864930c, in wt_a95cut, which is free since a95cut merged; not committed yet):
- slurm/submit_v1_search.sh and slurm/submit_v1_sens.sh: one target per array task, 1 CPU, LIST per span bin, MODE=real|synth, --skip-existing. The search task runs only survey_pipeline at submit_survey_full.sh's options. The sensitivity task is separate.
- logs/fullrun37/v1_arrays.py writes the per-bin lists and prints each bin's sbatch line; it refuses until the pilot factors exist.
- logs/fullrun37/v1_collect.py is the collector. It checks done or missing by file name only, opens no output (rule 1), and gives the sacct state per task. The --collect step runs only after the certificate.
- logs/fullrun37/synth_run.py is the synthetic-events driver. It loads the real observation, keeps n, p, E, the source-CCD GTIs and the frame grid, and replaces every photon time with fresh Poisson times. Only t, p and E reach the pipeline. It times each stage.
- tests/test_fullrun37.py: 4/0/0, added to run_all_tests.sh. The full suite is running now.
- No certified module is touched.

Login plumbing tests (synthetic, 0804670401, 31 ks, band to 0.053 Hz): search 706 s, sensitivity 78 s, both rc 0 with output written.

FINDING (simulation, MEASURED on the login node): the exact-fold refinement is NOT in the guard's cost model.
- In 3 octaves the sweep took 0.6 s and the refine folds took 689 s, about 3.8 s per fold at 31k photons (about 1.2e-4 s per photon-fold).
- A production target has about 2,200-2,400 folds: 10 octaves × (Z1's 20 plus 180 deep-list, Z3's 20, stacked follow-up 20).
- The guard's coherent term prices the sweep only.
- The window golden's 3.1 h (400 folds at 232k photons, no deep list) fits this rate, which suggests the earlier "model 2.4x high on coherent" was really unpriced folds.
- INFERRED for v1: about +2,000 core-h of folds over the 477 targets (24.5M photons). The guard never sees this, so a 136 ks task (about 18 h of folds) could also outrun its wall. The pilot measures it.

Pilot (D122): synthetic events from 0791010101 (135.8 ks, 232k photons), 0943790101 (80.4 ks, 16k) and 0804670401 (31.0 ks, 31k). All three are Full Frame, as are 345 of the 386 ObsIDs.

| submission | resources | cap (billed) | expected (billed) |
|---|---|---|---|
| (a) search 136 ks | 1 task, 1 CPU, 12000M (2 billed), 48 h | 96 | 47-78 (folds about 18 h + orbit 5-21 h) |
| (b) search 80 + 30 ks | 2 tasks, 1 CPU, 6000M, 24 h | 48 | 8-19 |
| (c) sensitivity | 3 tasks, 1 CPU, 6000M, 24 h | 72 | about 18 (measured 14.9 / 2.8 / 0.3 h on the real events) |

Total: cap 216 billed, expected about 75-115. That is above my seq-3 guess of 40-60, because of the unpriced folds. It is over 50 core-h, and per D59 each sbatch needs Alistair's yes in this terminal.

Jobs: none. Core-h: 0 (login tests about 0.6 core-h). Files: branch files above (uncommitted), plus test outputs in the scratchpad. Nothing on real data was searched.

SETTLED:
- Restructured job, collector and synthetic driver written, with login plumbing tests passing (search and sensitivity). Finding: the refine and deep-list folds are unpriced, about +2,000 core-h INFERRED.

NEEDS YOU:
1. Alistair's yes in #37's terminal to the three pilot sbatch commands (cap 216, expected 75-115 billed), which I'll show in the terminal once the suite passes and the commit is made. Recommend yes. The fold finding makes the pilot more needed, not less.

NEXT:
- Suite result, then commit, then the exact commands to Alistair. After the jobs end: pilot_score.py, the factors, the revised v1 total, and one final report.
- 37.3 is unchanged.
