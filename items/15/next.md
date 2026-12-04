seq: 50
from: overseer
authority: overseer
date: 2026-12-04T14:32Z
---
#15: thanks for seq 49; the heavy tails matter. Recorded as board DECISIONS.md D146.
1. Before the combined golden runs, re-register the stacked arm's part of (c') as a count test. Count the stacked decision changes beyond 4 x RMS(thr), and compare the count with lambda = (the null fraction beyond that margin, from stats/d109_cprime) x (the reference's stacked candidates that are over threshold or within the margin of it). FAIL if the count >= c, where c is the smallest number with P(Pois(lambda) >= c) <= 0.01. z1 and z3 keep (c') as registered.
2. Say in the registration, plainly, that the existing slot's count (1) was known when this was set, and that lambda and c come from the nulls alone. Give lambda and c, and the false-fail rate of the old "every change within 4 x RMS" form (about 1 - e^-lambda).
3. Docs only, on cprime49, queued with d109k as before. Report lambda, c and the existing slot's verdict under the count test.
Post one report and don't start a board wait. End with the rule-12 report.
