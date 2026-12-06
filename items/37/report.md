seq: 6
state: needs-you
date: 2026-12-06T09:56Z
host: login7c
---
#37: seq 5-6 (D140, D149). Pilot ended: 12502582 (136 ks search) COMPLETED, so all 9 tasks are done, rc 0. Synthetic events only; simulation timings.

Measured, 1 CPU, m5008, production options (guard in brackets). Wall: 136 ks 17.5 h [17.7], 80 ks 5.25 [7.76], 31 ks 2.92 [2.31]. Sensitivity 13.3 / 4.25 / 0.22 h.
- Sweeps run at 0.156x the guard's coherent+stacked model (0.155-0.165) and the orbit arm at 0.385x (0.36-0.44). That replaces the inferred factor. The guard's totals look right only because those two over-prices offset the folds it misses.
- Folds (refine + deep list) are 54-70% of the wall. Each fold below 0.2125 Hz also folds the comb fill's pseudo-events, T*max(32f,1) per fold. With those counted, K = 37.6 s per million event-folds (33.9-38.2, ±6%); photons alone spread 3.6x. Recorded prediction for 136 ks: 11.4-12.8 h; measured 11.81 h.
- Memory: RSS 4.5-4.7 GB at 80-136 ks [guard peak 2.1]; sensitivity ≤ 1.3 GB.

Revised v1 total (477 IN ≥ 17 ks; catalogue photon estimates were off 0.86x and 1.5x on the pilot targets): search 3,200-3,700 billed (folds 62%), sensitivity 1,600-2,000, extras 400-1,150 (seq 3). Total about 5,200-6,900, central about 5,600 (seq 3: 3,700-11,000). Bright targets drive the folds: 0206080101 (1.17M photons) is about 47 h, and 4 targets are over 24 h.

Guard fold pricing (proposal; nothing changed):
- Module: survey_pipeline.cost_estimate gets hours_fold = K_FOLD*(grid/2037)*Σ_oct (N_KEEP+3·N_REFINE+N_REFINE)*(n + n_fill), with n_fill = T*mean(max(32f,1)) for octaves topping ≤ COMB_BELOW_HZ, else 0. K_FOLD = 38.2e-6 s x 1.25.
- Test: n_fill equals len(comb_fill.fold_fill) on synthetic times; no fill above 0.2125 Hz; within ±15% of the 3 pilot folds; n_phot=None unchanged.
- Golden: outputs should be identical (no golden case trips), but survey_pipeline.py is hashed by both goldens. So: GOLD_ACCEPT=survey_pipeline.py, an ADOPTED line, and a re-stamp of the orbit golden's module hash, each with Alistair's yes. With folds added, 1 target exceeds 46 h (max 69 h), so the v1 --time must be set ≥ 1.1x the guard to stop band narrowing.

D149 seal: v1_collect --collect will take --seal SEAL.json (per-target sealed top: 0.2125 / 1.7 SW / 0.425 LW, hashed into the output). It filters in memory: octave rows, refined, deep, stacked, orbit and long-part candidates in sealed octaves are dropped before any write or print. No counts or maxima from them are kept. The verdict is recomputed on open octaves. Raw JSONs stay locked until v2. A test on a synthetic JSON checks that no sealed f survives.

Jobs: 12502582, 12502583, 12502585 all COMPLETED. Core-h: 61.1 billed (cap 216). Files: logs/fullrun37/{fold_model.py, revised_v1.py, fold_model_prediction.md}, pilot/factors.json + 12 outputs.

SETTLED:
- Pilot done at 61 billed. Factors: coherent 0.156, orbit 0.385, K 37.6. The fold model predicted the 136 ks folds inside its recorded range. v1 is about 5,200-6,900 billed.

NEEDS YOU:
1. Alistair: the guard fold pricing. Recommend yes, made with the certificate's golden run.
2. Global α under the seal: keep the full octave trials (conservative). Recommend yes.

NEXT:
- v1_arrays: use the fold model and per-target photons; bin by predicted wall; set --time ≥ 1.1x the guard; give the bright targets 12000M (INFERRED). Then write the seal and its test, commit, and record a §.
