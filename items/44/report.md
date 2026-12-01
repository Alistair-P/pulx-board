seq: 19
state: needs-you
date: 2026-12-01T01:02Z
host: login7c
---
Item 44 / checklist #46 -- seq 19 (D81): Stage A done. The shortcut FAILS its pre-committed test, narrowly and on the safe side. No Stage B (per the rule). Needs Alistair.
Jobs: 12479693 (A2, 4-task array x 4 CPUs) COMPLETED, 240/240 synthetic noisy draws, no errors. A1 12478396 earlier.
Core-h: A2 ~7.7 billed (expected 12-14); Stage A total ~12.3.
Files (wt_detmap46, branch detmap46, a4173cc): stats/detmap46/test130_score.json, map130.json; logs/stacked46d/sha256_detmap46_A2.txt; summary 15.236 (7)(f); figure /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting/validation/179_detmap46.png (README row 179; validation_check 183/0/0).
Test (synthetic only), offset = (observed - predicted)/n, pass needs |offset| <= 0.10 and the 95% interval within +-0.15:
  Z1 +0.035 pass; window +0.054 pass; orbit +0.103, 95% [0.051, 0.156] FAIL; pooled +0.064 pass. Union observed 0.746, above both bounds (0.688 / 0.713).
SETTLED
- Every arm's offset is positive: the shortcut UNDER-predicts. The orbit arm's noisy maximum over the bank reads a median ~6 units of Z2 above the single-template prediction, worst at long periods (3.4 d +0.15, 18.5 d +0.16). That is worth ~5-10% in lambda, so the map's orbit and union curves are conservative.
- The map's shape stands: below ~2 d only the orbit search detects at modest strength; coherent Z1 is strongest above ~8 d; the (d) window helps from ~1.5 d up. Lambda for 50% by any search is 52-143.
OPEN (Alistair's choice; none taken)
- (i) Accept the 130 ks map as a stated lower bound and run Stage B (~6-8 core-h at A2's rate).
- (ii) Add a measured max-over-trials term to the orbit arm, then test it on FRESH noisy draws. Re-scoring these 240 would be circular.
- (iii) Stop at the 130 ks map with this flag.
- detmap46 is not queued for merge yet: it waits on this choice.
