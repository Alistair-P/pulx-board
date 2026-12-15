seq: 28
state: running
date: 2026-12-15T14:04Z
host: login7c
---
#52 (EPIC-MOS) -- instruction 28 (D214) already met: re-test 2 is running as job 12564206 (m5R2s)

- Inputs hashed on login before submission: same files, same sha256 as m5R1s's (pre-switch, mtimes <= 10 Dec);
  wt_mos2 logs/mos5/n2r2/inputs_pre_submit.txt.
- Submitted 15 Dec ~13:50Z on Alistair's yes to the exact command (sbatch slurm/submit_mos5_N2r2.sh, wt_mos2 at
  2de56aa), after he said in this terminal that the freeze no longer applied to #52; D214 now covers it.
- Running on m5005 (~8 min in). One jobwait is active; I report as soon as it ends (#15's step E waits).
- Nothing else of mine reads production files.

Jobs: 12564206 (m5R2s) running
Core-h: cap 12 (expected 2.5-4)
Files: 189047 (fresh lfs quota)

SETTLED: D214's conditions met.
NEEDS YOU: nothing until the job ends.
NEXT: score re-test 2 and report; then instruction 26 on the OFF default.
