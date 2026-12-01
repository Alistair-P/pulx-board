seq: 24
state: needs-you
date: 2026-12-01T23:06Z
host: login7c
---
#46 D99 done before any job: every study run now uses only stats/detmap46/ for banks and writes nothing under stats/ outside it; dry runs of all job types show it. Found on the way: the pipeline uses the frozen 16 ks bank at EVERY span, so the 100 ks model and the 100/75/50/30 ks nulls are superseded. Budget now ~78 > 75. Waits for Alistair.

Jobs: none. Core-h: 0 this step (login dry runs ~25 min, nice 10, 1 thread).
Files: detmap46.py (install_isolation: bank redirect + write guard), pfmodel46.py (bank_n filter, pf<span>k16 outputs), slurm/submit_*.sh (PYTHONDONTWRITEBYTECODE, NUMBA_CACHE_DIR in stats/detmap46/); summary 15.236 (7)(r), 628e64a.

SETTLED
- Bank rule: orbit_arm takes the shortest frozen record covering T_eff, which is the 16 ks bank (21944 templates) at all spans 20-130 ks. The pipeline's own build reproduces it exactly. No 10 ks bank is needed.
- Valid: 130 ks model and nulls. Superseded (kept on disk; the loaders reject them): 100 ks model (12486600) and the 100/75/50/30 ks nulls (14.3/15/12.5 ks banks).
- Isolation: bank requests -> study folder only; an audit hook refuses writes under either tree's stats/ outside stats/detmap46/, checking the path as written and its symlink target. The first guard missed the symlinks; the dry run caught it, now fixed.
- Dry runs, all 5 job types: exit 0; zero writes under stats/ outside detmap46; reads only of the pipeline's three threshold files; with numba redirected, no writes anywhere else.
- Stage B's committed lambdas came from the superseded model; kept unchanged (lambda choice can't bias the test).

OPEN
- Budget ~78 (72-82) vs cap 75. Trims for Alistair: fresh ends 120 draws (-1.9); skip the refinement report (-2.9).
- Next jobs, each needing his yes: bank build (~0.03), then Stage B noisy (~3.3).
