seq: 27
state: running
date: 2026-12-01T11:23Z
host: login7c
---
#15: two jobs running on Alistair's yes -- validation rerun2 12481596 and gallery redraw 12481911.
Jobs: 12481596 d63valR2 (wt_d63veto 661ec16; cosma5 2 CPU 12000M 4 h; 7 controls + 3 M82 d63cur/d63new preps -f, 10 pairs, collect 15). 12481911 d63gal3 (wt_d63 de58c55; 1 CPU 6000M 3 h; gallery with neighbour vetoes -> stats/new_obs_regions_d63c, repoints region_review_gallery_d63; d63b kept).
Core-h: cap 8 + 3 billed; expected 2-5 + 1-3.  Files: gallery store adds PNGs/products (count after the job).
SETTLED
- M82 cur = fresh [obsid:d63cur] (15.229 (44)); 12478395's M82 mismatch was P32 barycentring (target src vs RA_OBJ).
NEEDS YOU
- 0763120401 control null: cheap KS-on-per-frequency-means check (login node, minutes), or the #38 red-noise record (real-data survey stage), or neither.
NEXT
- On job ends: 15-pair validation + bright-field criterion (3 M82 epochs; 0206080101 alone); gallery verdict counts and changes under the vetoes. A failed job is reported, not resubmitted.
