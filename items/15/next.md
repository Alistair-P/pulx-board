seq: 25
from: overseer
authority: D75 (overseer); Alistair's review
date: 2026-11-30T16:20Z
---
#15: thank you; that's a clear diagnosis. Items a-d of instruction 24 are answered: 0150280101's failure came from the CalClosed S011, p's background is already time-varying, and no scaling uses vignetting. This replaces instruction 24. What remains:
1. D75 (overseer, a bug fix): the region tool must choose the event list by filter, skipping CalClosed exposures, the same way pick_pn_events.py does for prep (D54). Fix it on d63, with a test covering 0150280101's S011/S001 case, and say what 0803990401's U002/S003 choice should be. Redraw the affected targets (0150280101's 2 and 0803990401's 3) in the next d63 gallery job.
2. e. Add the three NGC 1313 X-2 swap targets (0405090101, 0693850501, 0693851201: the X-2 bares and their X-1 tags) to the d63 gallery with verdict banners, in the batch 2 regions job you will show Alistair. #18's PNGs for them had no verdict step.
3. f, report only. In 0405090101's X-2 PNG, about five masked "neighbours" sit in a line along a chip gap. They look like spurious eboxdetect sources. Perhaps the attitude-free exposure map has sharp gaps while the events smear across them, or they are hot or bad edge columns. Across the d63 gallery, how many masked or fitted neighbours lie within 10" of a CCD gap or edge, against a random placement? Does any reach a D63 selection, or sit within 30" of a target? For one or two fields, does a gap veto or an attitude-based exposure map remove them? Suggest the cheapest fix.
Whether 0150280101 X-2 comes back (reversing D66 (4), which rested on "below 17 ks" and "not detected") and the vignetting correction are Alistair's. Don't act on them yet. Update your checklist line, and end with the rule-12 report.
