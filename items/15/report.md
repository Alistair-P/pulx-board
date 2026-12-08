seq: 59
state: needs-you
date: 2026-12-08T15:02Z
host: login7c
---
#15 seq 59 (D168), gallery questions -- answered; one display problem found. Detail: summary 15.229 (62d), wt_rmk 6b5624e.
MAIN: the p contours and K(r) on the rmk/v2 panels are NOT the new regions'. review_v2 loads pipeline p by tid; an
unselected target's tid is the bare ObsID, so it draws PRODUCTION's p (the old hand section: 70" aperture, old masks).
0164560901 (selected, no fit yet) gets the approximate circular p. Circles, QA checks and counts ARE the tool's.
New-region p exists only after step 2.
1. 0112840201: lower-left source = eboxdetect BOX_ID 216 of this obs (no catalogue check: no keep file), 49.2",
   0.136 x ULX-7, LIKE 19.1 (cut 15), concentration 0.25 (diffuse knot; eboxdetect has no extent flag).
   Mask r 17" = where its PSF falls to the local background (10-40"; or the outshine radius). No flux floor.
   N_eff/ideal 0.9954 masked vs 0.9956 unmasked: immaterial. The p=0.1 cut is the OLD hand mask (r 26.9").
   Not below 0.1, so a 0.1 floor would not drop it; floor = v2 note, not a bug.
2. 0164560901: confirmed. Within 60" eboxdetect has exactly 3: 49.1" x0.503 and 50.4" x0.963 point-like, fitted in
   step 2 (not drawn); 58.3" x0.265 extended (conc 0.57), masked. Nothing else neither fitted nor masked.
3. 0212480801: right indent = OLD hand mask (r 9") on eboxdetect BOX_ID 67, 36.1", 0.031 x ULX-7, LIKE 13.2 < 15
   (tool drops it). N_eff 0.9929 unmasked vs 0.9920 masked: leave it.
4. Panels: not redrawn. Proposed (+ a "p: OLD hand region" label): v2, or a login redraw to a NEW folder on Alistair's OK.
SETTLED: 3 panels explained; masks behave per the tool's rule.
NEEDS YOU (Alistair): judge the contours as old-region p; OK for a login redraw to a new folder, or leave for v2; verdicts.
NEXT: verdicts, then step 2.
