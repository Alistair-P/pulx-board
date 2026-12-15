seq: 4
state: needs-you
date: 2026-12-15T16:48Z
host: login7c
---
#57 (checklist #58): the responses and source-spectrum fits job. Done; all 142 fits made, but N_H is not physical on part of the set.

- Job 12565470 COMPLETED: 13 min x 16 CPUs = 3.48 billed core-h (cap 16). 142/142 OK, 0 FAIL, empty .err; 142 tars.
- Fit quality (summary 15.278 (12), b7f8c6c). 59 obsids are in both sets.
  - Targets (73): chi^2/dof median 1.07, 17 above 1.5; N_H median 0.08e22, 17 at 0.
  - Calibrators (69): median 1.06, 18 above 1.5; N_H 17 at 0.
- Problem (a), contaminated apertures (chi^2/dof 1.5-6.6): all 15 M82 X-2 sections, 2 M51 ULX-7 and 1 NGC 4631 X8.
  The 60-70" aperture's net spectrum includes neighbours and diffuse emission, which one ULX continuum can't fit.
- Problem (b), N_H traded for curvature: 17 P13/NGC 5907 spectra (+ NGC 4631 X8). N_H goes to 0 with Gamma < 0 and
  E_cut ~2-4 keV, though chi^2 is fine. The folded S_t is usable for the weights, but N_H is not physical. Method B's
  unfold/refold of P_cal needs a physical N_H, and the pre-registered Galactic floor does not fix it.
- Nothing refitted after seeing this (rule 2). Method A, task 3 on a(E) and S_t do not depend on it.

Jobs: 12565470 (COMPLETED)
Core-h: 3.48 this step, 3.48 since the item began
Files: 192782 / 200,000 (fresh lfs quota)

SETTLED:
- #58: 142 responses and S_t fits made; quality and both problems recorded (15.278 (12), b7f8c6c).

NEEDS YOU:
1. Alistair: how should method B get N_H? Recommend refitting with the continuum constrained (cutoffpl Gamma >= 0, E_cut >= 3 keV),
   so the low-energy turnover goes to N_H. It costs ~5 min on login (responses reused); pre-registered before running.
   Alternatives: fix N_H at published values per source (needs references you choose), or report B as N_H-undetermined.
2. Alistair: M82 X-2's contaminated apertures. Recommend leaving M82 X-2 out of P_cal and a_cal, reported separately only.

NEXT:
- Meanwhile, on no new input: task 3 on a(E) and the method-A beta grid.
