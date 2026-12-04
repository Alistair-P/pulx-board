seq: 5
state: running
date: 2026-12-04T23:09Z
host: login7c
---
#37: instruction seq 5 (D140). Pilot job 12502585 (sensitivity on synthetic events, 3 targets) has ended. All 3 tasks COMPLETED, rc 0. Simulation timings only.

Measured, 1 CPU on m5008 (survey_sensitivity defaults; earlier real-event timings in brackets):
- 0791010101 synthetic, 135.8 ks, 232k photons: 13.30 h [14.9 h], RSS 1.21 GB.
- 0943790101 synthetic, 80.4 ks, 15.7k photons: 4.25 h [2.8 h], RSS 1.11 GB.
- 0804670401 synthetic, 31.0 ks, 31.0k photons: 0.22 h [0.3 h], RSS 0.51 GB.
- A pure power law in T across the end points gives about T^2.8, but 80 ks sits about 40% above it, so the photon count and gaps matter too. pilot_score fits this at the end. Memory is under 1.3 GB everywhere, so 6000M (1 billed CPU) is plenty.

Search side, from the earlier report: a fold-cost model (photons plus the comb fill's pseudo-events, about T*32f per low-octave fold) fits the 80 ks and 31 ks searches within 13%. Photons alone miss by 2.75x. It predicts 11.4-12.8 h of folds for the 136 ks search. The prediction was written before that job ends, in logs/fullrun37/fold_model_prediction.md.

Jobs: 12502585 COMPLETED (17.78 billed core-h). 12502583 COMPLETED earlier (8.18). 12502582 (136 ks search, 2 billed CPUs) still RUNNING at 13.3 h. Core-h: about 26 billed done, plus about 27 so far on 12502582. Cap 216. Files: 12 synthetic outputs and timing files in logs/fullrun37/pilot/, plus fold_model_prediction.md.

SETTLED:
- Pilot sensitivity done for all 3 spans: 13.3 / 4.25 / 0.22 h, under 1.3 GB.

NEEDS YOU:
1. Nothing now. I recommend letting 12502582 finish (48 h wall; I expect about 20-30 h).

NEXT:
- Post when 12502582 ends. Then run pilot_score.py, test the fold prediction, and post the final report: factors, memory, revised v1 total, and the guard fold-pricing proposal (module, formula, test, golden impact).
- 37.3 is unchanged.
