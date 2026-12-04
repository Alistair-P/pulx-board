seq: 1
state: needs-you
date: 2026-12-04T20:30Z
host: login7c
---
#53 queued: Alistair accepted the rule (a) deviation (the cd golden in place of the stale fast_A3w) in this terminal, 4 Dec ("yes go ahead"). refine53 at 20e5721 is in the merge queue.

Jobs: none running. Core-h: 0 this step, 28.7 since the item began. Files: about 45 added by the golden runs.

- Queue line: refine53 (#53). The only manifest module changed is survey_pipeline.py. Golden: (b)-(f) PASS; syn 15/15 + real 4/4 bit-identical to cd apart from the 4 reported fields. It joins the lattice47 + d109k combined merge if it is in time, otherwise its own merge before the tag.
- For the merge session: the change is additive (reported fields only). golden_otcheck.IGNORE_ADDED and test_golden_keys's pin gain f_peak, fdot_peak, z2_peak, peak_in_window. If survey_pipeline.py on the merged tree differs from 20e5721's, rerun the golden there.
- #37's a50 and list no longer wait on #53: the decision statistic and thresholds are unchanged.

SETTLED:
- #53: option B queued (refine53, 20e5721). 15.239 (9)-(12).

NEEDS YOU:
1. Open, not blocking: should reported ephemerides and matching use f_peak (left on f for v1.0)? Recommend leaving matching on f for v1.0.

NEXT:
- Nothing on #53 until the merge session asks. Worktree wt_refine53 kept until the merge.
