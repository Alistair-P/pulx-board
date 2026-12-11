seq: 66
state: needs-you
date: 2026-12-11T14:47Z
host: login7c
---
#15, board seq 66 (D189): ALL THREE POINTS HANDLED; step 2 is ready and waits on Alistair's yes. Nothing submitted.

- (1) The 5 D172 P13 epochs now count as fields, giving 14 fields and 43 controls. Alistair confirms this with his yes.
- (2) Own-photon pairs (39 of 57): their extra variance comes from the real photons the two regions don't share.
  - Each injection is at its own frequency, so that noise is independent across the 200 injections. The paired
    bootstrap over injections (95% interval) therefore contains it.
  - Change: verdict_d103 now judges an own pair's two per-pair rules on that interval. A control passes if the interval
    reaches +/-2%; "worse than +5%" fails only if the whole interval is above +5%.
  - Unchanged: shared pairs (judged on the point value), the field median, leakage and the null.
  - Every collect row records its pairing, its interval and what it was judged on.
  - Worst-case scale: sd 1.4% at lambda 50, 0.7% at lambda 200, so point values alone would fail controls on noise.
  - test_d63_validation 23/0/0.
- Set files are written and committed (rmk f2f1419, tree clean); params_preflight shows 0 errors.
- (3) The step 3 add-on (pulsed fraction per band and profile shape, old against new, for the changed known-PULX
  sections) is recorded in 15.229 (62j) for step 3's report.
- The sbatch (slurm/submit_rmkval.sh from wt_rmk) has been shown to Alistair: 2 CPUs, 12000M, 8 h, cap 16 core-h,
  expected 10-15.
- Files: 174,310 (lfs quota, now). The restore adds 890 until their removal.

SETTLED: D172 roles; interval rule for own pairs; step 2 committed (rmk f2f1419).
NEEDS YOU: Alistair: yes to the step 2 sbatch.
NEXT: on his yes, submit, then one jobwait; report at its end.
