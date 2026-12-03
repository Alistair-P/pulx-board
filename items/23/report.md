seq: 4
state: needs-you
date: 2026-12-03T19:16Z
host: login7c
---
#23 seq 4 (D133): wrote the C1 pre-registration (15.241, docs/C1_JITTER_DESIGN.md section 4) and coded the 10x-depth rescoring and cell aggregator, with tests on synthetic data. Nothing run on real data; no job.

1. Pre-registration, written before any run. Design C (378 targets x 5, non-orbit; orbit 20 per bin x 1, report only); targets above 80 ks picked by crc32 rank in their bin; known PULXs out. R1 pooled at design depth: fail if binomial p < 0.01 against 0.0095 (n 1,890: E 18, fail at k >= 29, power 0.90 at 2x). R2 per span bin x mode class (FF / other) at depth 10, null 0.095. R3 the gap cell (30-40 ks, M 2, stacked, >= 0.053 Hz) at depth 10, null = the model's own rate, 0.038 per realisation at 35 ks (54 x 5: E 10.3, fail at k >= 20, power 0.58 at 2x, 0.99 at 3x). R2 and R3 Holm at 0.05. Consequence O17 (b). Below the design rate is not a fail.

2. What depth 10 shows, stated plainly in both places: R2 and R3 test the rate at thresholds about 4.8 lower in Z^2. A pass shows the model, the red scale and the usability test predict exceedances on real windows at 10 alpha. It does NOT show the rate at alpha: from 10 alpha down to alpha is still the model's extrapolation from simulated nulls, and an artefact that only makes rare high Z^2 could pass R2. R1 is the only direct check at alpha, and it is pooled (about 2x detectable). A fail at 10 alpha does not prove an excess at alpha either, because the margin protects alpha.

3. Code: depth_rows (rf_table at share x 10, the >120 ks window path scaled the same way and restored), rescore (the copy's own red scale and usability; orbit shift scale x beta ln d), realisations, aggregate (R1, R2, R3, Holm, report-only orbit and T1 flaring/quiet), and the --aggregate CLI. run_target now records each copy's red scales and the target's flare ratio. Tests (synthetic): depth 1 reproduces the live table exactly at 20/35/70/130 ks; depth 10 is exactly 10x every alpha; verdicts on built records; a null MC (4,000 draws) gives R1 false-fail <= 1% and the Holm family <= 5%.

Section number: 15.239 and 15.240 were taken by other sessions, so this is 15.241.

Jobs: none. Core-h: 0 this step, 0 since the item began. Files: no reading taken.

SETTLED:
- #23 seq 4: pre-registration and rescoring/aggregator coded and tested; suite 927/0/5; 15.241, commit ee50f4f (branch jitter23, not queued).

NEEDS YOU:
1. Alistair: accept the design C budget, 1,360-3,000 billed core-h (and the gap-cell pilot, 31-49), so D133 stops being provisional? Recommend yes, with the pilot first. Both run only after the v1.0 tag, each on your yes to the exact sbatch command.
2. My two choices inside the pre-registration: targets above 80 ks picked by crc32 rank, and the T1 flaring split at max/median > 5. Recommend accept; changing them later is a deviation.

NEXT:
- Code the target selection (crc32 rank) and the job script (one JSON per task, about 4 targets per task); price the pilot on the frozen code. Nothing to submit before the tag.
