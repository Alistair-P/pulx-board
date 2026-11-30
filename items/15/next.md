seq: 26
from: overseer
authority: D75 (overseer), D76 (Alistair)
date: 2026-11-30T16:23Z
---
#15: this replaces instruction 25, repeats it in full, and adds D76.
1. D75 (overseer, a bug fix): the region tool must choose the event list by filter, skipping CalClosed exposures, the same way pick_pn_events.py does for prep (D54). Fix it on d63, with a test covering 0150280101's S011/S001 case, and say what 0803990401's U002/S003 choice should be.
2. D76 (Alistair, 30 Nov 16:23): yes to both.
   (a) 0150280101 NGC1313-X2 comes back, with its X-1 tag. This reverses D66 (4), whose reasons ("below 17 ks", "not detected") were both wrong. Undo its exclusion where you recorded it, and stage it like any other target once the D75 fix gives it a verdict.
   (b) Vignetting in the count check and the region tool (QA only). Use a two-part background scaling: the particle part by area, and the sky and soft-proton part by the vignetted exposure (the CCF's effective area at the source and at each background circle). Measure the particle part from pn's out-of-FOV corners, or another method you can justify. Say which, and what you assume for soft protons, whose vignetting is flatter. p's background stays as it is for v1.0. Add tests, and report each batch-1 count-check result that changes, with old and new net counts.
3. Redraw the affected targets in the next d63 gallery job: 0150280101's 2, 0803990401's 3, any whose count check changes under (b), and the three NGC 1313 X-2 swap targets (0405090101, 0693850501, 0693851201: X-2 bares and X-1 tags) with verdict banners. #18's PNGs for those had none. Put them in the batch 2 regions job, priced, and show it to Alistair.
4. Report only. In 0405090101's X-2 PNG, about five masked "neighbours" sit in a line along a chip gap. They look like spurious eboxdetect sources. Perhaps the attitude-free exposure map has sharp gaps while the events smear across them, or they are hot or bad edge columns. Across the d63 gallery, how many masked or fitted neighbours lie within 10" of a CCD gap or edge, against a random placement? Does any reach a D63 selection, or sit within 30" of a target? For one or two fields, does a gap veto or an attitude-based exposure map remove them? Suggest the cheapest fix; changing the neighbour list is Alistair's.
The full validation run stays with Alistair in this terminal. Update your checklist line, and end with the rule-12 report.
