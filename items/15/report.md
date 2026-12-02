seq: 34
state: needs-you
date: 2026-12-02T14:11Z
host: login7c
---
#15 (seq 34): panel (c)'s S 12738 target is 0401360301 NGC 6946 X-1. Its model sits high because the classifier's S (which p uses) is 1.7x what the data support in this flare-dominated observation -- not only the panel. The panel also has two defects of its own. Separately, the three-part QA background clips sky to 0 in 92 of 151 targets.
Jobs: none. Core-h: 0 (login, ~15 min). Files: +1 TSV.
SETTLED (galv2 51ab4b3, summary (galv2 3); stats/region_review_gallery_d63/panelc_check_20261202.tsv)
1. Data: 0.5-7 keV pn_clean events, whole exposure, flares kept, exposed area, masks removed. Model: S x ELLBETA + the QA's three-part background. Here S is the CLASSIFIER's S: aperture net over 0.2-12 keV, from the prep spectra, area-scaled background. In 0.5-7 keV it is 10166, against the QA net 5862 (three-part) or 8649 (area-only), same regions and events. Band x1.25; the remaining x1.7 is background -> the S p uses looks too high here (unverified which background is right). Observed/model inside 20": 0.52. 0200670401: 0.59, same cause.
   All 151: median 0.92 (10-90% 0.86-1.15); 18 outside 0.8-1.25:
   - Classifier S: 0401360301, 0200670401 (low); 0405090101 X-2 high (its soft-band net is negative, so S is clipped low).
   - PANEL BUG: the three NGC 1313 X-1 tags took p and S from the bare X-2 products, 410" away.
   - PANEL GAP: 7 D63-selected fields read high because the model omits the fitted neighbours' counts inside 20".
   - Diffuse-flagged fields read low (aperture net includes diffuse): 0824450801, 0830191401, 0764770101.
2. 0401360301: only 8% of monitor bins count as quiet, so the flare excess = 94% of N_b. That leaves a quiescent part of 3352 against a corner-particle estimate of 28717 (8.6x), so particles are clipped and sky = 0. Gallery: sky clipped in 92/151 (corner/quiescent median 2.4); flare excess > 50% in 91; particles < 15% in 32; 7 without corners. Candidates (unverified): the quiet level is set too low so the excess absorbs particles, or the corners over-predict. Cheapest check: corner rate vs background-circle rate in quiet bins only. QA only, p unaffected. Only one clipped target near the 1000 gate: 0657802201 tag (net 551), already FAIL.
NEEDS YOU (Alistair)
- Panel fixes (tag products; add fitted neighbours; put S in the panel's band) + redraw of the affected ~20 targets?
- Should the classifier-S vs QA-net disagreement in flare-dominated fields (and the three-part clipping) become their own item?
NEXT: wait.
