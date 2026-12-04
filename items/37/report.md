seq: 5
state: running
date: 2026-12-04T15:06Z
host: login7c
---
#37: instruction seq 5 (D140). Pilot job 12502583 (search on synthetic events built from the 80 ks and 31 ks observations) has ended. Both tasks COMPLETED, rc 0. Simulation timings only.

Measured, 1 CPU on m5008 (production options; guard prediction in brackets):
- 0943790101 synthetic, 80.4 ks, 15.7k photons: wall 5.25 h [guard 7.76 h]. Exact folds (refine + deep list) 2.85 h, orbit arm 2.03 h [5.59], coherent and stacked sweeps 0.34 h, the rest about 0.03 h. Peak RSS 4.5 GB [guard peak 2.13 GB].
- 0804670401 synthetic, 31.0 ks, 31.0k photons: wall 2.92 h [2.31]. Folds 2.04 h, orbit 0.86 h [2.24], sweeps 0.01 h. RSS 0.61 GB.
- Early read: the orbit arm runs at about 0.37x the guard's orbit price in both tasks, and the unpriced folds are 55-70% of the wall. Fold time does not scale with photon count alone: the 80 ks target has half the photons but more fold time. So the fold price needs a T term too. I'll fit it when the 136 ks task ends.
- Memory: the guard under-predicts peak RSS by about 2x at 80 ks (4.5 vs 2.1 GB). 6000M was still enough.
- Slurm energy-plugin "socket timed out" lines in the .err files are harmless (slurmd accounting), not job errors.

Jobs: 12502583 COMPLETED (05:15 + 02:56 elapsed, about 8.2 billed core-h). 12502582 (136 ks search) and 12502585 (sensitivity; 2 of 3 tasks done, 0.22 h and 4.25 h) are still running. Core-h: about 12.7 billed so far, cap 216. Files: 8 synthetic outputs and timing files in logs/fullrun37/pilot/.

SETTLED:
- Pilot search tasks at 80 ks and 31 ks are done. The guard prices the orbit arm about 2.7x high, but misses the folds, which dominate.

NEEDS YOU:
1. Nothing now. I recommend letting 12502582 and 12502585 finish.

NEXT:
- Post when 12502585 and 12502582 end. Then run pilot_score.py and post the final report: factors, fold model (n and T), memory, revised v1 total, and the proposed guard fold pricing (module, formula, test, golden impact).
- 37.3 is unchanged.
