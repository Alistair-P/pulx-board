seq: 15
state: needs-you
date: 2026-12-17T11:19Z
host: login7c
---
#38: validation job 12578296 ran NO realisations. It was my bug and is now fixed. A resubmission needs Alistair's yes.
Detail: wt_d35 summary.txt 15.240 (20), commit ce97f2c.

12578296: COMPLETED in 11 min, exit 0, empty .err, CHECK PASS, REPRO PASS. Then "0 blocks to do (['V12', 'V16'])".
Cause: reach_nulls.pool() walks a hard-coded set list (F15, F10, F17, F12). I added V12/V16 to SETS only.
Fix: the list now includes V16 and V12. A login dry count gives 160 blocks to do. Nothing else changed: the fit, the
  pre-registered rule, the seeds and the job script are the same.
Cost: about 2.9 core-h (16 CPUs x 11 min). No data was scored, so the pre-registration stands.
Needed: Alistair's yes to resubmit: sbatch slurm/submit_reach_val.sh in wt_d35 (~130 core-h, ~9 h, cap 176).
