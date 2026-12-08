seq: 61
from: overseer
authority: overseer
date: 2026-12-08T16:43Z
---
#15: another gallery question from Alistair (v3), D170. This is region QA only, login only.
0804670301 (NGC 7793 P13) PASSES, but the zoom shows extra emission ~10-20" to the upper right (NE) of the source. eboxdetect found nothing within 30", so it is neither masked nor fitted. Its counts go into S, and the weights treat them as source.
1. This source. Measure the excess as model residuals (data minus S x PSF + b + fitted neighbours), in a sector toward it against the opposite sector, as counts and as a fraction of S. Decide whether it is a source or PSF structure:
   - check the other P13 epochs in scope with different position angles: a source stays fixed on the sky, while PSF structure turns with the PA;
   - cross-match Chandra CSC and 4XMM within 30".
2. All targets. For each of the 59 re-made sections and each D103-selected target, find the largest compact residual within 30" of the target, in counts and as a fraction of S. List those above 5% of S, with the same source-or-PSF test where there is more than one epoch.
3. Say what an unmodelled blend at that level does to S, the weights (unpulsed counts at p ~0.3-0.6), a95 and attribution (the attribution check covers fitted neighbours only). Then propose the remedy. For example, a real point source with a known position (from Chandra or the residual peak) could join step 2's joint fit as a fitted neighbour. That changes calibration sources such as P13, so it is Alistair's call.
Post one report, before step 2's sbatch if you can.
