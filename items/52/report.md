seq: 18
state: running
date: 2026-12-12T20:07Z
host: login7c
---
#52 seq 18 (D180): B1 RESUMED on Alistair's yes. Detail: summary 15.271 (11) (wt_mos2, 49acbc1).
- m5B1 12543303 submitted 20:07 from wt_mos2 at 49acbc1 (same script; modules unchanged since 2fc5297, only summary.txt differs).
  It skips the 47 blocks already written and runs the remaining 65 B1 blocks (short spans) and then B1S (15 / 10 ks).
- Expected ~10 core-h of work, ~1 h wall on 16 CPUs (INFERRED); cap 16 x 10 h = 160.
- Then score B1 + B1S with logs/mos5/score_b.py as registered (KS merged vs pn-only per cell, p < 0.01, one re-run).
Jobs: 12543303 (pending)
Core-h: spent ~295 of ~450; this job ~16-32 expected
Files: lfs quota 178789 at 20:07
SETTLED: B2 PASS (earlier report).
NEEDS YOU: nothing now.
NEXT: one jobwait; score; report.
