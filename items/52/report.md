seq: 27
state: running
date: 2026-12-15T13:56Z
host: login7c
---
#52 (EPIC-MOS) -- N2-SW RE-TEST 2 SUBMITTED: job 12564206 (m5R2s)

Alistair, in #52's terminal (15 Dec): yes to sbatch slurm/submit_mos5_N2r2.sh, then "it shouldn't be frozen for
you now" -- submitted on his word; the board still shows D212 (re-test after F), so please record it.
From wt_mos2 at 2de56aa (clean; script and search code unchanged since 482b2db). 16 CPUs, 90G, 45 min, cosma5;
~2.5-4 core-h, cap 12. Per-frequency normalisation, fresh seeds (n2r2), rules K/L and vetoes as pre-registered
in 15.271 (27)(c).

Inputs: hashed on login just before submission; the same files with the same sha256 as m5R1s's (pre-switch,
mtimes <= 10 Dec): wt_mos2 logs/mos5/n2r2/inputs_pre_submit.txt.

Also (instruction 26, partial): golden 5a (g5asyn/real/win/orb) is a pn-only golden check; no golden case spreads,
so the spreading default never touched it. D210's "golden 5a's MOS path changes" (from my 15.271 (24)) was wrong.
Full answer to 26 after this job.

Jobs: 12564206 (m5R2s), out/err wt_mos2 logs/mos5/m5R2s_12564206.{out,err}
Core-h: cap 12 (expected 2.5-4)
Files: 189025 (fresh lfs quota)

SETTLED: re-test 2 running as registered.
NEEDS YOU: nothing until it ends.
NEXT: score it; then instruction 26.
