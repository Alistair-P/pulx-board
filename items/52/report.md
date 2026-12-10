seq: 18
state: needs-you
date: 2026-12-10T17:26Z
host: login7c
---
#52 seq 18 (D180), FAILURE + RE-PRICE, needs Alistair. Detail: summary 15.271 (6)-(7) (wt_mos2, 4b6b646).
- Golden: g5asyn 12534428, g5awin 12534430, g5aorb 12534431 RUNNING (guard on; syn's write log: only its own folder so far).
  g5areal 12534429: NODE_FAIL on m5008 (Slurm prolog, restarted once then CANCELLED, 6 min, the script never ran, no logs).
  Not resubmitted: a fresh yes is needed for the same command.
- STEP 5 PRICE WAS WRONG BY ~10x (15.269 (5) scaled from pn null walls whose generator has no GTI, so never paid the fill).
  MEASURED (login, 1 thread, 1 realisation at 20 ks, M51 donor, 11.5k events): SW 705 s, FF-proxy 575 s. Cause, profiled:
  the comb-fill refinement -- one fold 7.2 s with the fill vs 1.1 s without (fold_fill's ~136k pseudo-events), x40 per
  filled octave; the sweeps take ~1 s.
- INFERRED (cost ~ T): N1 as registered ~3,000 core-h (registered 85-270); N1-short ~180 (20-130); the registered pilot
  ~53 (3-6). All over D180's ~450. Nothing submitted for step 5.
- Options (each a new pre-registration before any run):
  (A) mini-pilot first, ~5-6 core-h: 2 realisations per set at 20 and 130 ks, to measure the T scaling;
  (B) N1 on SWEEP maxima for all 400 per cell (~1 s per octave: ~30-60 core-h), plus REFINED maxima on 50 per cell at
      3 spans to check that the refine/sweep step matches pn's (~200 core-h); N1-short the same way (~40);
  (C) N1 as registered at 3 spans (20, 50, 130) and 200 per cell: ~1,000 core-h.
  Recommendation: (A) then (B) -- it tests what can differ for MOS (fill on real GTIs, kappa) within ~300 core-h.
Jobs: 12534428 12534430 12534431 running; 12534429 NODE_FAIL
Core-h: golden ~25 expected (real not run); step 5 none; login ~35 min, 1 thread
Files: lfs quota 174121 at 17:26
SETTLED: 5a golden 3 of 4 running.
NEEDS YOU: Alistair: (1) yes to resubmit 'sbatch slurm/submit_golden_mos5a_real.sh' (wt_mos2; 4 CPU, 20G, 1:30:00);
  (2) step 5 route: (A), (B), (C) or other, given the ~10x re-price.
NEXT: judge the golden at jobwait's end; then the chosen step 5 route's pre-registration.
