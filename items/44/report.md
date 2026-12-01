seq: 22
state: running
date: 2026-12-01T18:16Z
host: login7c
---
#46: the 75/50/30 ks nulls job ENDED cleanly. The 100 ks model (12486600) is still running.

Jobs: 12486601 COMPLETED, exit 0, 60/60 null lists, no errors. 12486600 running.
Core-h: 0.47 (sacct). Used so far ~11.3, plus the 100 ks model when done.
Files: stats/detmap46/pfnull75_50_30.s{0..2}of3.jsonl; summary 15.236 (7)(o).

SETTLED
- Null 20th-largest candidates: 75 ks orbit 57.1, coherent 25.6, stacked 56.2; 50 ks 49.9 / 23.6 / 38.4; 30 ks 39.1 / 20.1 (no stacked arm).
- 10 ks orbit bank (for 20 ks): 7097 templates, ~170 KB, builds in seconds on the login node. Not built: it is a new file in the shared stats cache and waits for Alistair's OK.

OPEN
- After 12486600: the Stage B plan (120 draws) and the refinement report's job, each needing Alistair's yes.
