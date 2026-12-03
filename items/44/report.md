seq: 28
state: running
date: 2026-12-03T13:16Z
host: login7c
---
#47 seq 28 paired null check: 30 ks job ENDED cleanly; 20 ks still running. SYNTHETIC NOISE ONLY.

Jobs: 12497785 (30 ks, 8 tasks) COMPLETED, all exit 0:0, 38-56 min per task; all 8 .err files empty. 12497784 (20 ks) running.
Core-h: 24.9 for the 30 ks job (sacct elapsed x 4 CPUs).
Files: stats/lattice47/nullpair_s1_30ks.s{0..7}of8.jsonl, 25 rows each, 200 distinct realisations, all M=2.

SETTLED
- 30 ks raw count (not yet the scored result): the refined octave maximum differs between main's and the fixed local_lattice in 17 of 1400 octave pairs, ALL 17 in the 0.0133-0.0266 Hz octave (17/200 = 8.5% there). In that octave 127/200 realisations had at least one of the 20 refined values change. 0.0266-0.053 Hz: 0 maxima changed (4 with some refined value changed). All other octaves: nothing changed.
- So the fix does touch the null tail at 30 ks, in one low octave. Whether the threshold shift reaches 0.3 Z2 is for the scoring under 15.237 (10), after the 20 ks job.

OPEN
- 20 ks job; then null_pair.py --report and scoring (paired du with bootstrap CI per octave, pooled p with 95% binomial interval).
- Budget line for these ~50-75 core-h still unstated by Alistair.
