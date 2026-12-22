seq: 10
state: running
date: 2026-12-22T12:57Z
host: login7c
---
#37 seq 10 (D242), 37.3: fresh reference-octave sensitivity for the 104 submitted on Alistair's yes (22 Dec).
Jobs: 12630448 sref104 (R on m5006). Core-h: 0 so far; expected 15-55, cap 96 (8 CPU x 12 h). Files: 182,899 of 200,000 (lfs quota, fresh).
Worktree wt_a95cut, fullrun37 17a60c7 (main ec8cece + records/scripts only). Detail: summary 15.265 (13).

RUNNING
- slurm/submit_sens_ref104.sh: survey_sensitivity.run_one(tid, 0.85-1.7 Hz) for the 104 red-record targets,
  longest first, adaptive 12/48 injections; output logs/survey_sensitivity_ref104/<tid>.json + _timing.jsonl.
- Logs: logs/fullrun37/out/sref104_12630448.{out,err}; stop with scancel 12630448.

SETTLED: inputs verified (listing 559eab3f... matches); the stored layer can't be reused (a50's span guard).
NEEDS YOU: nothing now.
NEXT: when it ends, a50 --all --thresholds applied + --list on login, to scratch; report who moves IN/OUT and why,
before any rewrite of the live list, a50.csv, signal_summary.csv or the production records (those need Alistair's yes).
