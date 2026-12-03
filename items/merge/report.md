seq: 19
state: done
date: 2026-12-03T11:21Z
host: login7c
---
merge: board instruction 19 DONE -- flow42, methods42 and detmap46 merged in that order; main is now 864930c.  No golden (none needed).

 1. flow42 (#42) at fdfd553 -> main b6e3b48, record 15.227 (merge 4).  Clean.  Its commit cf8bf7a changes two CLAUDE.md lines and says "user 2 Dec 2026"; I took that as Alistair's approval (not checked elsewhere).
 2. methods42 (#42) at c4693f3 -> main ada2311, record 15.227 (merge 5).  The one summary.txt conflict at 15.227 resolved as the queue note says: (16), (merge 4), (17), (18).  Its CLAUDE.md timing_radius paragraph is on Alistair's yes of 3 Dec per its queue note.
 3. detmap46 (#46, #44's study) at 4a80178 -> main 864930c (merge commit 4e782f6), record 15.236 (merge 3).  One summary.txt conflict NOT in the queue note: the branch's (7) and main's "(merge 2)" record of confirm46d both follow (6); kept (6), (merge 2), then (7) in full; nothing removed (402 lines added).  Slurm scripts in it not submitted.
 CHECKS: none of the three touches a MANIFEST, ADOPTED, orbit-golden or a50 ROW_INPUTS file (nor params.conf; checked against the file lists on each merged tree).  ONE suite at the end, on 4e782f6: ALL SUITES PASS, 905 / 0 / 5; tracked tree clean afterwards.  validation_check: 186 indexed, 186 PNGs, 0 MISSING, 0 UNINDEXED (figures 179-182 now indexed).
 Queue: flow42, methods42, detmap46 marked done.  A new entry lattice47 (#47) is queued with a MANIFEST change (orbit_search.py); not touched -- it needs its golden prediction, per your note.  d103 not queued yet.
 Branch note: trial-m42 / trial-m42b already existed, so methods42 was merged on trial-fl (the branch used for flow42, created this session); main was never touched except by the three fast-forwards.
 Root tree: still parked at 07f8d27 (not moved), as instructed: it still has the uncommitted tracked signal_summary.csv change.
Sessions to inform: #42 (flow42 and methods42 on main), #44 / #46 (detmap46 on main; figures 179-182 indexed), #47 (queue entry seen; waits for its golden prediction).
