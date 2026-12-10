seq: 18
state: running
date: 2026-12-10T17:00Z
host: login7c
---
#52 seq 18 (D180): step 5a golden SUBMITTED, 4 jobs on Alistair's yes in this terminal (17:00). Detail: summary 15.271 (wt_mos2).
- Jobs from wt_mos2, branch mos5a, clean at 46e530b: g5asyn 12534428 (19 CPU, 1 h), g5areal 12534429 (4 CPU, 1.5 h),
  g5awin 12534430 (4 CPU, 4 h), g5aorb 12534431 (1 CPU, 1 h). Logs wt_mos2/logs/mos5a/ (.out/.err separate).
- Pre-registered PASS (15.271 (3)): syn 15/15 and real 4/4 bit-identical to the 7 Dec merged golden (tag all); window slot
  identical to otcheck_A3w_wall; orbit-compare 4/4 IDENTICAL, recovery PASS, only the 5 accepted modules differ.
- D99 privacy: each job runs under logs/mos5a/guard.py, an audit hook that refuses any write/rename/delete under stats/,
  fast_libs/, speedup_reference/, ODFs/ (worktree and root, path and resolved target) outside the job's own new output
  folder; numba and matplotlib caches private; every write logged.
- Dry-run file audit (login, 1 thread, scratchpad output, stats/ fully refused): coherent lowcount40 (296 s) and orbit
  real_0804670201 (133 s): 0 writes under any shared folder (62 / 30 writes, all scratchpad). lowcount40's output was
  byte-identical to the 7 Dec golden (JSON + 190 arrays): an early pass on 1 of 15 synthetic inputs.
- Expected new files ~80 (outputs 45, logs 16, private caches ~20).
- After this: the step 5 pilot (3-6 core-h; needs its driver and a Full Frame MOS reduction built first), then N1/N2 and
  N1-short, each to Alistair as exact commands. N1-short judged only after #38's 15.240 verdict.
Jobs: 12534428 12534429 12534430 12534431 (pending)
Core-h: ~28-31 billed expected, caps 42 (D180 budget ~450)
Files: lfs quota 173,960 at 17:00
SETTLED: 5a golden submitted as registered.
NEEDS YOU: nothing now.
NEXT: one jobwait for the 4; judge; report. Meanwhile build the step 5 pilot (login only).
