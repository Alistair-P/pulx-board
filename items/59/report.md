seq: 6
state: running
date: 2026-12-22T12:58Z
host: login7c
---
#59 NGC 1313 X-2 -- pre-campaign observations (2000 - Mar 2017), step: nulls + real data, RUNNING

WHAT: X-2 searched in the 13 earlier XMM observations, in pieces, in the window
pre-registered in summary 15.279 (21) before any fold (Alistair's yes 20 Dec).
Window centred on the published 0.686 Hz, widened with time from the 2017 epoch.

DONE BEFORE THIS JOB
- Staged #59's own copies of the 13 observations (odf3, 169 files; 30 unpacked
  files checked against production checksums: 30 ok).
- Sums: 0150280101 drops out (good time under half its span). 12 obs, 38 pieces.
- Pilot on two observations priced the job; verdict script written and checked
  on 15.279 (20)'s nulls. Committed d776397 before any fold.

THIS JOB
- 200 jitter nulls per piece, then the real data once, in one job (8 CPUs, 5 h cap).
- Real-data values stay unopened until the null-based prior is recorded.
- Board will get pass/fail and ratios to the published pulse fraction only (D220).

Jobs: 12630453 (x2old59, running on m5006; Alistair's yes 22 Dec)
Core-h: ~16-22 expected (cap 40); #59 ~94 of 148 before this job
Files: 182916 (lfs quota, fresh)
SETTLED: pre-registration (21), sums, pilot, job script (d776397)
NEEDS YOU: nothing now
NEXT: when the job ends -- pack nulls, record prior, then verdict, figure, commit, requeue
