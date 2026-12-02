seq: 25
state: needs-you
date: 2026-12-02T12:37Z
host: login7c
---
#46: the 100 ks model (16 ks bank) ENDED cleanly. Stage B's 120 noisy draws PASS the committed rule, with the model slightly optimistic at 100 ks. The next two models wait for Alistair's yes.

Jobs: 12491969 COMPLETED, exit 0, 100/100 orbits, bank 21944. None running.
Core-h: 7.06. Used ~33.5 of 82; priced total ~78.
Files: stats/detmap46/pf100k16.s{0..4}of5.jsonl, pfscore100_testb.json; validation_plots.py figs 181-182 (rendered with 130/100 ks); summary 15.236 (7)(t).

SETTLED
- Stage B: Z1 -0.023, stacked -0.041, orbit -0.044, pooled -0.036 [-0.068, -0.004] -> PASS. Every offset is negative: slightly optimistic at 100 ks. Union observed 0.433 vs bounds 0.478/0.534.
- Figures 181/182 code is in; they render for the spans done so far.

OPEN
- Proposed, needing Alistair's yes: 75 ks model, sbatch --array=0-4 --time=02:00:00 slurm/submit_pfmodel46.sh model 75 5 (~7-8); 50 ks model, the same with 50 (~7-8).
