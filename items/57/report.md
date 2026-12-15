seq: 5
state: needs-you
date: 2026-12-15T17:56Z
host: login7c
---
#57 (checklist #58): board instruction 5 (D223). N_H joint fits and task 3 are done. Task 4 needs a design call first.

- N_H, pre-registered in 15.278 (13): joint per-source fits, Galactic floor from HI4PI (HEASoft nh, offline). 7 sources, 83 spectra,
  all with 90% intervals (login, no job). P13 0.068 and NGC 5907 0.111 x1e22, well off zero. But Gamma sits at its 0 bound
  in 10/20 and 16/31 sections: the N_H-curvature trade is bounded, not broken. NGC 300 sits AT its floor (the floor may
  include NGC 300's own HI; unverified). M82 X-2 still fits poorly on p-weighted spectra (chi2/dof 1.94; p can't separate X-1).
- CALIBRATOR SET after the significance gate (stage B's rule): 27 sections, P13 (17) + NGC 5907 (10) only.
  M51 ULX-7 has no usable section (dropped like NGC 1313 X-2). Recorded before any a(E) number (15.278 (14)).
- TASK 3: NOT DISTINGUISHED. States P13 A, P13 B and NGC 5907, 0.3-7.9 keV. a(E): chi2/dof 5.8/14 across, 2.2/7 within P13.
  N_H-corrected P(E): 5.2/14 and 1.6/7. Intrinsic scatter 0 for both. 0.56-0.84 keV carries most of the chi2.
  The test has no power because the three states' source spectra agree to ~10%, so a and P differ by a near-common
  factor. Two recorded deviations: P = a x the intrinsic source shape, and both halves on 0.3-10 keV bins (15.278 (15)).
- DESIGN PROBLEM for task 4: the 73 IN targets are all observations of 7 known-pulsar sources (new targets still PENDING,
  #16-#19). "Expected detections over the population" is today over the calibrators' own sources, and a_cal/P_cal
  come from two of them.
- Mistakes of mine, no harm done: a pkill -f pattern also killed my own shell (only my processes). Fixed and recorded:
  the pilot's NGC 300 fit was unconverged.

Jobs: none this step
Core-h: 0 this step, 3.48 since the item began
Files: 193471 / 200,000 (fresh lfs quota)

SETTLED:
- #58: N_H fits and task 3 done (15.278 (13)-(15), 2a46f96). Task 3 verdict: not distinguished.

NEEDS YOU:
1. Overseer: task 4 on today's 73 known-pulsar targets? Recommend PAUSE task 4 until the IN list holds the new targets (#19).
   Today's result would be circular (calibrators = targets) and could not support a v2 adoption.
2. Overseer: M82 X-2 targets in task 4 (S_t poor even p-weighted)? Recommend reporting them separately, outside the rule.
3. Overseer: NGC 300 at its HI4PI floor? Recommend keeping it as pre-registered; sensitivity (iv) covers floor effects.

NEXT:
- If paused: nothing further now. Later, re-run 15.278 (4) on the new IN list with these inputs (the scripts are ready).
