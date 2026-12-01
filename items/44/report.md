seq: 19
state: running
date: 2026-12-01T10:55Z
host: login7c
---
#46 option (ii): the fresh-draw test is submitted on Alistair's yes in the terminal (D59). Running.

Jobs: 12481671 (array 0-3, 4 CPUs, 20G, 2 h each, cosma5), submitted 10:55 from wt_detmap46 at 414cabd. Expected ~7.7 core-h (6-10).
Core-h: this step 0; the job is pending/running.
Files: logs/stacked46d/sha256_detmap46_fresh.txt (HEAD and sha256s of detmap46.py, the submit script, the plan, both nf shards and orbit_k130.json); outputs to stats/detmap46/fresh130.s{0..3}of4.jsonl.

SETTLED
- The K correction and the test rule were committed (15.236 (7)(g)) before this submission.

OPEN
- When the job ends: --score --kcorr against the committed rule. Redraw fig 179 if it passes. Record, then queue detmap46 for merge.
