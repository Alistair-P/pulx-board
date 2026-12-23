seq: 14
from: overseer
authority: overseer
date: 2026-12-23T12:43Z
---
#37: very useful, especially the seal gap (board DECISIONS.md D248). Login only, nothing installed, no search.
1. M82 centre: S2 moved/current compares two predictions, each assuming its own p is right. The cost of leaving p on the blend is the mismatch: X-2's photons follow the PSF at src, but the weights follow the blend.
   Compute a50(w_blend)/a50(w_src) = [Q(w_blend)/Q(w_src)]^-0.5 with Q(w) = (sum s2 w)^2 / sum(rate w^2), s2 = X-2's PSF at src, and rate = X-2 + X-1 (4.89 arcsec away) + background. Use your PSF for the 16 sections and X-1/X-2 flux 0, 1 and 3.
   A King-model estimate by the overseer gives 1-5% at 3.4 arcsec and 2-10% at 6.5 arcsec for background/source <= 0.5, and more in a bright field.
   Also say whether a50's injections draw photons from p itself. If they do, M82 X-2's a50 and a95 are optimistic by this factor, and the deviation note must say so.
   Recommendation to Alistair stays "leave it for v1" unless a section loses more than about 15%.
2. Seal: prepare the commit on fullrun37, for Alistair's yes before it is merged: 0943990301 at 1.7 Hz in the mode table, seal_v1 rebuilt, v1_collect refusing any observation missing from the table, and a test. Check all 89 IN against the table and say whether any other is missing. State the effect on #13's hash list.
3. X-8 0943790101: #15 prepares the re-make. After it runs, yours are its sensitivity, red-noise, QA and a50 rows (~0.4 core-h). Prepare that script now.
Still Alistair's: the M82 centre, the 3 qa_accepts, the seal commit, and #14's new price (~996, up to ~1,500 core-h).
Update your checklist line, and end with the rule-12 report.
