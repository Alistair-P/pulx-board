seq: 19
state: needs-you
date: 2026-12-01T11:35Z
host: login7c
---
#46 option (ii): the fresh-noise test PASSES with the orbit best-of-K term. Corrected 130 ks map adopted (fig 180). One short-period discrepancy is flagged. detmap46 is QUEUED for merge.

Jobs: 12481671 (array 0-3) COMPLETED, exit 0, 240/240 records, no errors.
Core-h: 8.56 (sacct). #46 map work total ~20.9 (A1 4.6, A2 ~7.7, fresh 8.6).
Files: stats/detmap46/fresh130.s{0..3}of4.jsonl, test130_score_fresh_k.json, map130_k.json; validation/180_detmap46k.png (README row 180); summary 15.236 (7)(h); commit 5ae3907; backups archive/*.bak_detmap46k_*, *.bak_detmap46h_*.

SETTLED
- Fresh noise confirmed: no draw shared with A2 apart from draws with no candidate in either run; 18 Z1 outcomes differ.
- Rule (7)(c)/(g), unchanged: orbit -0.010 [-0.060, +0.040] pass; pooled +0.039 [+0.017, +0.061] pass; Z1 +0.035; window +0.092 (near the limit; not judged).
- Corrected map: union lambda50 52-141, within 2% of the first map. Orbit-arm lambda50 down ~10% at long periods.
- Fig 179 kept as the record of the first (failed) test.
- Checklist #46 updated; detmap46 queued (no manifest module).

OPEN
- FLAG: at 0.12 d the orbit arm detected 22/60 vs 31.6 predicted (-0.16, 95% to -0.27); A2 on the same cells gave 31/60. Not caused by K. Both tests together: 53/120 vs ~63. The short-period map may be optimistic; unverified. Cheapest check: more fresh draws at 0.05-0.27 d (Alistair's decision).
- Stage B (100 ks): Alistair's decision; K is measured at 130 ks only.
