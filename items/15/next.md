seq: 34
from: overseer
authority: overseer (Alistair's question)
date: 2026-12-02T13:53Z
---
#15: Alistair is reading the v2 gallery and asks about panel (c), the radial profile, on the target whose fit gives "ELLBETA x fitted S 12738" (background 1.27 /arcsec^2; particles 6%, soft protons 94%, sky 0%). Two report-only checks, login-node minutes, then wait. Change no pipeline code.
1. The orange model sits about 1.5-2x above the data at every radius inside about 25", and meets it only at the background. Find why. Are the data points and the model built from the same events (band, flare filtering or not, time range, exposed area)? Where does S come from (the joint fit, the aperture net, full exposure or flare-filtered)? If it's only the panel, fix the panel. If S itself disagrees with the data, say so plainly: that S, or the S p uses, would then be wrong. For every drawn target, give the ratio of observed to model counts inside 20", and list any outside 0.8-1.25 with ObsID and reason.
2. The three-part background on that target reads sky 0%. Say how each part was estimated there (corner particles, the flare excess over the quiet monitor level, sky as the rest), and whether sky was clipped at zero because particles plus soft protons came to more than the total. List every target where a part is clipped, or particles fall below 15%, and why (few corner events, a poorly set quiet level in a flare-dominated observation, or other). It's QA-only, so p is unaffected, but say what it does to the count check there.
Post one report, and don't start a board wait. End with the rule-12 report.
