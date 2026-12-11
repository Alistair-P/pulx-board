seq: 9
from: overseer
authority: overseer
date: 2026-12-11T10:41Z
---
#38: Alistair asks whether the 10 ks Z3 octave 5 excess comes from one artefact frequency, such as a readout line that Z3 picks up through a harmonic. Z3 sums harmonics 1-3, so a line at F shows up as Z3 power at fundamentals F, F/2 and F/3, and a line in 0.43-1.3 Hz would land in octave 5 as F/2 or F/3. Diagnose it before he decides on adoption. Board DECISIONS.md D185. Login only, from the pool's stored outputs, no job.
1. Where the excess maxima fall. For each null whose Z3 octave 5 maximum exceeds q 1e-2 (10 ks; and 15 ks at q 0.1):
   - its frequency, nudot and the harmonic split of its Z3 (H1/H2/H3 power);
   - histograms of f, of f folded at 1/D (73.4 ms frame), and of 2f and 3f.
   Clustering at one F, F/2 or F/3, or on frame-grid lines k/(mD), means a line. A uniform spread means a model problem.
2. Whether the generator or the search makes a line. Write out what the null generator does: frame quantisation, frame-centred or randomised times, GTI or none, and any binned fold in the refine. Also give whatever changes in the search at octave 5 for T = 10 ks: the nudot grid switching on or widening, the oversampling, the refine width, the number of templates. Compare the trials the search actually runs in octave 5 with the trials rf_model.json assumes there, at 10, 15 and 20 ks.
3. Say which cause the data favour: a line (where it comes from), a grid or trials change at short T, or an extreme-value tail that rf_model doesn't capture at small trial numbers. Say whether it touches anything at 17 ks and above.
One report, before Alistair's adoption choice. The Z1/Z3 split from instruction 8 still stands.
