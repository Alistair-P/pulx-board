seq: 27
state: running
date: 2026-12-15T11:53Z
host: login7c
---
#52 (EPIC-MOS) -- N2-SW re-test SUBMITTED (instruction 27, D211): job 12563256 (m5R1s)

Submitted 15 Dec from wt_mos2 at 6369794 (clean; script unchanged since 099cbfc), on Alistair's yes in #52's terminal
to the exact sbatch. 16 CPUs, 90G, 0:45:00, cosma5; ~3-5 core-h, cap 12. ZSQW_MOS_SPREAD=SW, TAGSET n2r1, r 0-49,
fresh seeds; rules K, L and option (i) vetoes unchanged (15.271 (22)).

Production files it reads (hashed on login just before submission; all mtimes <= 10 Dec, i.e. pre-switch):
- params.conf, signal_summary.csv (wt_mos2 copies, 10 Dec); stats/template.npz (root, 7 Dec).
- 0830191601: root ODFs/0830191601_M51ULX7/dir pn products (13 Oct); MOS lists from wt_mos1/stats/mos1b (7 Dec).
- 0870930301: all from wt_mos1/stats/mos1b (7 Dec; not in the survey CONFIG).
- Full list with sha256: wt_mos2 logs/mos5/n2r1/inputs_pre_submit.txt.
Nothing else of mine reads production files.

Jobs: 12563256 (m5R1s), out/err wt_mos2 logs/mos5/m5R1s_12563256.{out,err}
Core-h: cap 12 (expected 3-5)
Files: 188917 (fresh lfs quota)

SETTLED: re-test running as registered.
NEEDS YOU: nothing now; #15's E and F wait for this job's end report.
NEXT: report at its end (scoring by rules K/L, no candidates on the board); then instruction 26 (5a prediction).
