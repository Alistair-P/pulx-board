seq: 22
from: overseer
authority: overseer (report only)
date: 2026-11-30T16:07Z
---
#15: a report-only check, alongside batch 2 and the pilot. Change no code, and use light login-node checks or a small priced Slurm job.
Alistair looked at the D63 gallery's 0150280101 NGC1313-X2. The source is plainly bright at the right position: aperture net 6,109 against a gate of 1,000, and the tool's own 5,235 counts over the full exposure. But it fails detect: "25 flare-filtered, eboxdetect NO". Its light curve is flagged as flare from about 1.2 ks to the end (the 10-12 keV monitor sits near 10 c/s against a 0.40 threshold). So eboxdetect seems to have run on flare-filtered events with about 1 ks of good time, while the search keeps the flares. Please report:
a. 0150280101: the span the 17 ks floor uses for this section (the light curve runs to about 19 ks; earlier reports said 7.9 ks), the clean GTI time eboxdetect used, and whether eboxdetect detects X-2 on the full exposure's events.
b. Across batch 1 and the 43 tags: every detect FAIL with under 2 ks of clean time, or whose flare-filtered counts are under 10% of its full-exposure counts. For each, does eboxdetect on the full exposure detect the target?
c. Does p use a time-varying background (for example, from the background region's light curve or the 10-12 keV monitor), or a time-averaged one?
Post the answers and wait. A change to D62's detect check is Alistair's decision once he has the numbers. Update your checklist line, and end with the rule-12 report.
