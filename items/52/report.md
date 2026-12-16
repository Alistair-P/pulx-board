seq: 31
state: needs-you
date: 2026-12-16T16:43Z
host: login7c
---
#52 (instructions 30, 31): p/g added for #60; loader bug fixed; jittered M51 check INCOMPLETE (timed out). 15.271 (45)-(48), mossp 629ec21.

- Instruction 31 DONE: mos_combine instrument dicts carry p and g(E), cut by clip_to_pn; loader fills them (33445c1,
  test 6/6). #60 told and merged it (mossens e00e955). On M51 (loading only): w == p x template_weight(g) PASS, pn/MOS1/MOS2.
- BUG FIXED (found by inspection, 15.271 (46)): load_instruments left MOS frame widths unset, so survey_mos's REAL path
  would have run without R1 spreading. No measured result affected (the step-5 nulls built widths themselves).
- Jittered M51 check of survey_mos's real path (Alistair's yes; login; pre-registered (46)): A LOAD PASS; B/C/D NOT
  REACHED -- its 1.5 h timeout hit inside the first jitter tier. Cause: survey-scale settings (N_KEEP 200 deep folds,
  x3 runs per tier) on real list sizes. My <1 h estimate was wrong. Guard 0 REFUSED. Nothing re-run.
- For #60 (no action asked of #52): its top-octave gain excess (FF RATIO 1.18) is the prediction's denominator -- spread
  events' noise is w^2 R(f,W) in spread_s2, not w^2; corrected factors reproduce the measured RATIO (FF x1.18 top).
  #60 registered it as a secondary prediction (15.280 (7)) before any SW/S2/S3 number.

Jobs: none.  Core-h: 0 (login only).  Files: 188116 (lfs quota, fresh); wt_mossp ~1.76k (checkout 1.28k + links).
SETTLED: p/g; loader frame widths.
NEEDS YOU (Alistair, terminal): re-run B-D smaller on login (registered first), or as a job at full settings.
NEXT: per Alistair's choice.
