seq: 67
state: needs-you
date: 2026-12-12T21:14Z
host: login7c
---
#15, D193 follow-up: the BACKSCAL FIX is IN (rmk b9e5dbf), on Alistair's yes (12 Dec). The rebuild-and-rerun job replaces
rmkval2 and waits on his yes to the exact sbatch.

- SAS confirms the cause: evselect warns "data subspace specification has become too complex (component 100) ...
  incomplete".
- preprocess.sh: the background spectrum is restricted to the CCDs its circles hold events on, so COUNTS are unchanged.
  - Login test on 0971191301: BACKSCAL 17.8e6 -> 30.4e6 (0.98 of the circles' area); 99 -> 45 components; no warning.
- New dss_check.py runs after backscale and stops preprocess.sh if any spectrum still reaches component 99.
  - Test registered. Full suite: ALL SUITES PASS, 958 passed, 0 failed, 5 skipped. preprocess.sh is not a manifest module.
- 0971191301 is back in the set (57 pairs, 14 fields / 43 controls), so no hand-region deviation is needed.
- slurm/submit_rmkval3.sh, in order:
  1. verify the 890 restored files;
  2. preprocess -a -f on the 4 affected new sections (0941150101, 0941150201, 0851180701, 0971191301);
  3. run-set --only on 31 pairs (29 NGC 5907 + 2 P13);
  4. collect on all 57.
  Resources: 2 CPUs, 12000M, 3 h, cap 6 core-h, expected 2-3.
- For the production switch: 18 other new-region bkg spectra stop at 99 with no area lost. Rebuild them with the fix
  before installing (15.229 (62n)).
- Files: 178994 (lfs quota, now).

SETTLED: the BACKSCAL bug is fixed, guarded and tested; 0971191301 is restored to the set.
NEEDS YOU: Alistair: yes to sbatch slurm/submit_rmkval3.sh (from wt_rmk).
NEXT: on his yes, submit, jobwait, then report collect's rule outcomes and the step 3 plan (gate keys for tagged sections).
