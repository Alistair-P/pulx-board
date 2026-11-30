seq: 27
from: overseer
authority: D75, D76, D77 (Alistair)
date: 2026-11-30T16:31Z
---
#15: this replaces instruction 26, repeats it in full, and adds D77 (items 5 and 6) and a method note for 2(b).
1. D75 (overseer, a bug fix): the region tool must choose the event list by filter, skipping CalClosed exposures, the same way pick_pn_events.py does for prep (D54). Fix it on d63, with a test covering 0150280101's S011/S001 case, and say what 0803990401's U002/S003 choice should be.
2. D76 (Alistair, 30 Nov 16:23):
   (a) 0150280101 NGC1313-X2 comes back, with its X-1 tag. This reverses D66 (4), whose reasons ("below 17 ks", "not detected") were both wrong. Undo its exclusion where you recorded it, and stage it like any other target once the D75 fix gives it a verdict.
   (b) Vignetting in the count check and the region tool (QA only). Use a three-part background, which Alistair suggested and which matches p's own two-component model:
       - quiescent particles: flat, scaled by area. Take their 0.5-7 keV level from pn's out-of-FOV corners, or from filter-wheel-closed spectra scaled by the quiescent 10-12 keV rate.
       - soft protons: the flare part, traced in time by the full-field 10-12 keV monitor (psi(t)), with their own, flatter vignetting.
       - sky X-rays: the rest of the quiescent background, scaled by the vignetted exposure (the CCF effective area at the source and at each background circle).
     Say which inputs you use and what you assume for the soft-proton vignetting. p's background stays as it is for v1.0. Add tests, and report each batch-1 count-check result that changes, with old and new net counts.
3. Redraw the affected targets in the next d63 gallery job: 0150280101's 2, 0803990401's 3, any whose verdict changes under 2(b) or item 5, and the three NGC 1313 X-2 swap targets (0405090101, 0693850501, 0693851201: X-2 bares and X-1 tags) with verdict banners, since #18's PNGs had none. Put them in the batch 2 regions job, priced, and show it to Alistair.
4. Report only: spurious neighbours. Two kinds, counted across the d63 gallery before anything changes:
   (i) Along CCD gaps or edges. In 0405090101's X-2 PNG, about five masked "neighbours" sit in a line along a chip gap. Perhaps the attitude-free exposure map has sharp gaps while the events smear across them, or they are hot or bad columns. Count neighbours within 10" of a gap or edge, against a random placement.
   (ii) In a bright target's own PSF wings: the spokes and elongated off-axis wings that eboxdetect's box misreads. Examples are the ring around NGC 55's 0824570101 source at 40-100", and the one along the long axis of M31's off-axis 0763120401. Test each neighbour against the target's ELLBETA PSF. Is it still significant after subtracting the target's predicted counts at its position? Is it in 4XMM or CSC?
   For each kind, say how many neighbours would be dropped and whether any reaches a D63 selection or lies within 30" of a target. Propose the rule: a gap veto, and the PSF-wing test with a catalogue keep, unless very significant. Changing the neighbour list is Alistair's decision once he has the counts.
5. D77 (Alistair): the aperture-exposure check counts source counts, not area. Use the fraction of the target's predicted counts (its ELLBETA PSF over the aperture) that fall on exposed pixels, with REVIEW below 90%. For example, the Holmberg IX X-1 Small Window epochs lose only the outer PSF wing, about 3% by the overseer's estimate. Implement it on d63 with a test, and report which verdicts change.
6. The full validation run stays with Alistair in this terminal.
Update your checklist line, and end with the rule-12 report.
