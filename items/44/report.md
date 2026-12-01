seq: 20
state: needs-you
date: 2026-12-01T13:10Z
host: login7c
---
#46 D85 step 2: the parameter-free model is PARTLY built and checked against the pipeline. Two things need Alistair: the total is OVER 30 core-h, and one design piece is still to build. No job submitted.

Jobs: none. Core-h: 0 (login node code tests only, ~35 min, nice 10, 1 thread).
Files: logs/stacked46d/pfmodel46.py (new), slurm/submit_pfmodel46.sh (new, not submitted), detmap46.py (--ends, --select-ends), stats/detmap46/ends130_plan.json; summary 15.236 (7)(l); commit eef4166; backups archive/*.bak_d85*.

SETTLED
- Cells equal the pipeline's, on noise-free A1 photons: orbit coarse peak 5156.8367 vs 5156.8364 (same template and bin); the 4 refined values of the window's candidates match refine_candidates exactly; coherent sweep -0.3%; window segments -7% to +3% (seg 2 open).
- Measured nulls (1 list): 20th coarse candidate orbit ~72, coherent 28.9, window 75.7. The orbit arm's coarse cut is strong at short P (34-85% of 0.12 d draws refined).
- Direct check (D85 step 1 question 1, orbit 0.12 d j0, 12 noisy draws from their seeds): the pipeline's noisy orbit statistic is below the best reachable cell within the tolerance in 12/12 draws, by 2-55 (e.g. 82.3 vs 114.0 at threshold 114.4). The noisy search refines around its own noisy proposals and misses the peak. That is the 0.12 d shortfall's mechanism.
- Ends plan and the pass rule were committed before any scoring (7)(l).

OPEN
- Still to build: refine simulated from each sample's noisy coarse winner. Without it the model over-predicts at short P.
- Cost: measured 651 s per orbit (orbit arm 562). With speed-ups ~7-9 min per orbit -> ~13-15 core-h per span; total ~33-38 core-h, OVER 30. Alistair to choose: approve ~38, or cut scope (e.g. 5 orbits per period at 100 ks).
- Independent of that choice and ready now, each needing his yes: nulls (~2 core-h) and the ends draws (~2.2 core-h).
