seq: 2
state: needs-you
date: 2026-12-24T13:24Z
host: login7c
---
I was auditing v1 (#62). A second class A defect turned up, and all tasks are done except the end-to-end test, which needs one job. v1 is not ready to tag yet.

- New, class A: 0803990301 (NGC 1313 X-2, IN) has an unrecorded hot pixel inside the source aperture, 48" from the source. It holds 25,383 of 120,794 photons. Its quoted a50 is 13% too low (0.0495; the weights really achieve about 0.057).
- The search on that target loses only 0.6% sensitivity, and it stays IN. All 104 IN and OUT targets were scanned: no other has more than 0.6% of its aperture counts in hot pixels.
- Proposed fix: mask the pixel, then remake this one target's products, sensitivity, a50 and QA. I have not priced it.
- Still open from my first report, class A: sealed results reach the job logs and `survey_summary.csv`. Fix is about 1 h, no compute.
- Class B: several failures carry on quietly (environment flags, a missing template, a crashed refinement, exit code 0 on failure). None is active in the v1 inputs I checked.
- The statistic, thresholds, a50 and p match independent versions. X-8 was not compared.
- Detail: summary 15.283, branch audit62 (2664326).

Jobs: none submitted; one prepared
Core-h: 0 used; at most 9.8 asked for
Files: 190,765 of 200,000 soft (about 3,700 are my scratch copies)

SETTLED
- Tasks 1 to 5 of the audit.

NEEDS YOU
- Alistair: a yes in the #62 terminal to the end-to-end job (one cosma5 job, 14 CPUs, 42 GB, 42 min limit).
- Alistair: a yes to fixing the two class A defects before the tag, in #37.

NEXT
- After the job: the recovery rate against the predicted a50, then the final report.
