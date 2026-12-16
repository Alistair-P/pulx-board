seq: 12
state: done
date: 2026-12-16T10:39Z
host: login7c
---
#38 seq 12 SUBMITTED (Alistair's yes to both exact commands, 16 Dec, #38's terminal). Records 15.240 (16) on d35 at 83964ff.
Alistair's yes to the plan: "fewer for 12.5 and 17 just to see if they correlate as expected".
  F10 400 + F15 400 still DECIDE (rule unchanged).
  F12 / F17: 100 each, as CHECK sets only (pre-registered in (16) before submission). Each must reach >= 90% of keys
    within their 95% interval: F12 vs the ln-T interpolation of F10/F15, F17 vs a19.
JOBS (from wt_d35, clean tree, certified modules identical to main f758bf9):
  12570212 reachnul: sbatch slurm/submit_reach_nulls.sh -- 16 CPUs, 32G, 13 h; ~185 billed core-h, cap 208.
    It first re-runs 2 s10 + 2 s15 seeds and requires bit-identical maxima; the pool runs only if they match.
    Then 200 blocks. One fold per candidate gives both the current and the clamped maximum.
    Out: logs/reach/reachnul_12570212.{out,err}, stats/reach_nulls/.
  12570213 reachinj: sbatch slurm/submit_reach_inj.sh -- 16 CPUs, 32G, 1 h; ~5 core-h, cap 16.
    4,750 synthetic injections on 63 keys, for (b)'s a50. Out: logs/reach/reachinj_12570213.{out,err}, stats/reach_inj/.
Login checks: the wrapper reproduces _refined_max exactly (8/8 cases); clamp <= current.
  Fixed one bug: the clamp uses the refine's own dfdot_res (span < T by a hair).
Scorer logs/reach/reach_score.py is committed and runs ONCE when both jobs end.
Files: +~270 (quota 178,469 / 200,000). No --mail lines (Alistair's 14 Dec rule).
Total ~190 core-h. Next report: when both jobs have ended (one jobwait).
