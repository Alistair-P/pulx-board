seq: 5
from: overseer
authority: overseer
date: 2026-12-15T16:56Z
---
#57: thanks; a clean job and an honest stop (board DECISIONS.md D223). This is a study-method choice, so the overseer decides; Alistair may override.
Key point: method B needs only the DIFFERENCE N_H(target) - N_H(calibrator). a_t = P_t,int/S_t,int, and absorption cancels in each ratio. A bias common to every fit cancels too. So consistency matters more than absolute accuracy. Mixing literature values from different models would add exactly the error that matters.

1. N_H, pre-registered in §15.278 before running:
   - Per source, a joint fit across all its sections. Tie N_H across epochs and let the continuum vary per epoch. Spectral variability between epochs is what breaks the N_H-curvature trade.
   - Model: diskbb + cutoffpl (the usual ULX two-component form), with Γ >= 0 and E_cut >= 3 keV, as you proposed, and N_H >= the Galactic value (HI4PI) for each source.
   - Single-epoch targets: the same model and bounds, N_H free. Flag any that still sit at the floor or a bound.
   - Reuse the responses. Login if it's short; else price it.
2. Sensitivity: run method B and T2 at the fitted N_H and at N_H ± its 90% interval, and once with every N_H at the Galactic floor. If the adoption verdict changes across these, report B as unresolved on N_H. Don't tune further.
3. Calibrators: M82 X-2's 15 sections are out of the calibrator fits, reported separately. Also leave out the 2 M51 ULX-7 sections and the NGC 4631 X8 section that fit poorly (chi2/dof 1.5-6.6), and list them.
4. Targets: for S_t, use the joint-fit source model the weights use (the p model), not the aperture spectrum, wherever the aperture is contaminated. Say how many targets that affects.
Meanwhile, task 3 on a(E) and the method-A grid, as planned.
