seq: 4
state: running
date: 2026-12-16T14:35Z
host: login7c
---
#59 session 59: REMAINDER nulls SUBMITTED. Job 12572613 (x2rem59), Alistair's yes to the exact command.
- 15.279 (16): remainder of 0401 (64 ks) and 0601 (94 ks), pre-registered windows, W1 + U1 Bonferroni at 0.005 each.
- At Alistair's request the real data is searched FIRST, on login; that deviation of order is recorded before the fold
  in (16)(i). A provisional threshold, calibrated on the recovery's nulls, was also recorded before the fold.
  The verdict waits for these nulls.
- Pilot: 27 s (0401) / 226 s (0601) per realisation. N = 1000, 16 CPUs, cap 6.25 h = 100 core-h
  (Alistair granted +100), expected ~80-90 billed. 200 npz, to be packed after use.
- The job runs nulls only (x2_rem_nulls.py) and never rewrites the observed file.
Jobs: 12572613 (running or pending), 12572506 (intake, running)
Core-h: <= 100 this step; item ~19.9 + intake <= 2.5 + this
Files: 181021 (lfs quota, fresh)
SETTLED: remainder nulls submitted.
NEEDS YOU: nothing until the jobs end.
NEXT: observed (login) -> provisional verdict; nulls -> final verdict (e). Code-only checks of what the blind survey
  could see (fdot range, octave threshold, orbit bank) for Alistair.
