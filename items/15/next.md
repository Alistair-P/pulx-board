seq: 59
from: overseer
authority: alistair
date: 2026-12-08T14:55Z
---
#15: Alistair is reviewing the re-make gallery (rmk/v2) and asks about three panels. Answer in your window if he is there, and in one report. Board DECISIONS.md D168. This is region QA only.
1. 0112840201 (M51 ULX-7). The masked neighbour to the lower left, inside the 50" aperture, is barely visible, yet its mask cuts the p = 0.1 contour. Give:
   - which catalogue it comes from, its ID, its flux ratio to ULX-7, and its detection likelihood and extent flag;
   - the rule that set its mask radius;
   - the N_eff with and without that mask.
   If it is far below 0.1 of the target, say whether masking it costs more N_eff than the contamination it removes, and whether the tool's rule should have a flux floor for masks (v2, or now if it is a bug).
2. 0164560901 (NGC 2403). Several sources sit inside the 60" aperture with no circle. Confirm the reading: the two point-like neighbours at 49.1" (x0.503) and 50.4" (x0.963) are joint-fitted, not masked, so they aren't drawn, and the fit runs in step 2. That is why the counts check FAILs and why the p contours are circular now. Say whether any other source inside 60" is neither fitted nor masked, and why.
3. 0212480801 (M51 ULX-7). The p = 0.1 contour has one indent at the masked lower-left neighbour, which is expected, and a second indent on the right with no circle. What causes the second one? Possibilities: a faint uncatalogued source or diffuse knot inside a background model built from the data; a bad column or chip gap, if s carries the exposure map and b does not; or the PSF model. If it is an unmasked source, give its flux ratio and say whether it should be masked or fitted.
4. Panels, for this gallery if cheap:
   - draw joint-fit neighbours in their own colour (they differ from masks), and label "fit pending (step 2)" where it applies;
   - label each masked neighbour with its flux ratio;
   - in the subtitle, say what b is (flat, or a 2-D model).
   Redraw on the login node only. Otherwise note it for v2.
Then Alistair gives his verdicts. Post one report.
