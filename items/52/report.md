seq: 18
state: running
date: 2026-12-11T14:19Z
host: login7c
---
#52 seq 18 (D180): step 5a GOLDEN PASS on every pre-registered rule; route (A) pilot submitted. Detail: summary 15.271 (8)-(9) (wt_mos2, 4eb271d).
- Golden, all COMPLETED, empty .err: syn 15/15 and real 4/4 bit-identical to the 7 Dec merged golden; window slot
  (real_0791010101, 135.8 ks) IDENTICAL to otcheck_A3w_wall; orbit 4/4 IDENTICAL, recovery PASS (z2 155.35 vs 81.26).
  So with one GTI table the arms run byte-identically with 5a in place.
- Jobs: g5asyn 12534428 (34 min), g5aorb 12534431 (14 min), g5awin 12534430 (3 h 19 min), g5areal 12534998 (41 min;
  Alistair resubmitted it after 12534429's NODE_FAIL on m5008). Billed ~30.7 core-h (caps 42).
- D99: guard refused nothing in all four; every write was in the job's own output folder or its private numba/mpl cache.
- 5a stays unmerged and unqueued (D180); its golden is rerun at merge if main's reference moves.
- Step 5: Alistair chose (A) then (B) (10 Dec). (A) mini-pilot pre-registered (15.271 (8): timings only, never scored;
  12 realisations, SW + FF-proxy, 2 each at 20 and 130 ks, 1 each at 15 and 10 ks; seeds 52.09e6 / 52.29e6 ranges).
  Dry-run audit: zero shared writes. SUBMITTED on his yes: m5pilA 12538458 (4 CPU, cap 4 h = 16 core-h; ~6-8 expected).
- After (A): pre-register (B) (sweep maxima for all 400 per cell, plus a refined subset checked against pn's refine step;
  N1-short the same) with a price from (A)'s timings, then to Alistair.
Jobs: 12538458 running (golden 4/4 done, 1 NODE_FAIL)
Core-h: golden ~30.7 billed; step 5 so far 0 (pilot running); D180 total so far ~31 of ~450
Files: lfs quota 174,294 at 14:19
SETTLED: 5a golden PASS.
NEEDS YOU: nothing now.
NEXT: one jobwait for 12538458; then (B)'s pre-registration and price to Alistair.
