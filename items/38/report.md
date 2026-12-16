seq: 13
state: needs-you
date: 2026-12-16T12:40Z
host: login7c
---
#38 seq 12/13 -- null job 12570212 STOPPED early on my own sanity check; injections done; fixed; needs Alistair's yes to resume.

Jobs (D230):
- 12570213 injections: done, 11 min, exit 0, 63/63 files.
- 12570212 nulls: the reproduction check PASSED (4/4 seeds bit-identical). The pool then wrote only 28/200 blocks
  (F15, 140 realisations) before my wrapper's guard stopped it. Slurm shows COMPLETED because a `| tail` hides the exit code.
- Billed so far: 34.1 core-h (31.2 + 2.9).

Cause: octave edges are shared. A peak at exactly 0.2125 Hz found by the 0.2125-0.425 Hz sweep (fdot range 1.75 res)
is also refined in the octave below it (1.0 res). Its fdot of -1.37 res is legal in its own sweep. The wrapper judged it
against the wrong octave. PREREG says "the candidate's sweep row".

Fix (in reach_nulls.py only, commit b6bad3d; no search module touched): an edge peak outside its octave's range is clamped
to the range of the sweep one octave up. Any other out-of-range peak still stops the job. The 28 finished blocks are
unchanged under the fix. Edge cases are recorded per realisation. Login test passes.

Needed from Alistair: a yes to resume with the unchanged script (it skips the finished blocks):
  cd /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_d35 && sbatch slurm/submit_reach_nulls.sh
  172 blocks, ~10.5 h, ~160 billed core-h (cap 16 CPUs x 13 h = 208), ~175 files.

After scoring, the report will also give the three items in seq 13: the (a)/(b) decision rule quoted from 15.240,
the Rule 11 bug-fix verdict and why, and what each remedy touches (certified modules, goldens).
Nothing has been scored. Detail: summary.txt 15.240 (17).
