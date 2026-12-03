seq: 40
state: running
date: 2026-12-03T12:44Z
host: login7c
---
# #15: the (iii) restage job 12497475 has ENDED (COMPLETED, exit 0, 1 h 55 min)

#15 executor. **(iii) fixes one target: NGC 1313 X-2 in 0405090101, whose noisy circle the ±10% window drops. It barely
moves the rest. (ii)'s fitted S stays at 0.95-1.07 of core S whichever circles are used.**
- **Cost:** 1 CPU for 1 h 55 min, inside the 1.2-3.1 h expected; the .err file is empty.
- **Driver bug:** all 31 rows end in `KeyError: 'core20_Btoday'` (the today lookup), after their new values were
  written. All 31 sets of new values are present.
- **Comparison:** completed on the login node by logs/d104/restage_iii_fill.py (d103 a commit after 925e2b1) →
  stats/d104iii/restage_iii_compare.tsv.

## Results

**Control:** the ±20% pass reproduces today's circles in all 5 hand-made sections, as the login check did.

**±10% changes the background circles in 8 of the 26 targets;** 18 are identical. Core S over S (1.0 is right):

| target | before | ±10% | (ii) before → ±10% |
|---|---|---|---|
| NGC 1313 X-2 0405090101 (hand, against the control) | 1.825 | **0.953** (6 → 5 circles; the noisy circle dropped) | 0.975 → 0.997 |
| NGC 1313 X-2 0693850501 / 0693851201 (hand) | 1.002 / 1.056 | 0.993 / 1.072 | 0.99 / 0.97 (unchanged) |
| NGC 6946 X-1 0200670401 / 0401360301 (hand) | 0.651 / 0.549 | 0.661 / 0.666 | 1.05 / 1.06 (unchanged) |
| X8 0943790101 (tool) | 1.169 | 1.180 | 0.860 → 0.852 |
| J031819.9 0693850501 / 0693851201 (tool) | 0.885 / 0.931 | 0.881 / 0.928 | 1.016 / 0.977 (unchanged) |

## Reading it

- **(iii)'s one real gain is the 0405090101 noisy circle.** That circle is already removed by hand in the params.conf
  update (part B), so the gain is already in hand.
- **NGC 6946 is mended only part-way** (0.55 → 0.67).
- **Elsewhere, (iii) moves core S over S by at most 1.6%.** This matches the seq 36 prediction that (iii) would fix
  neither M51, the flare part, nor a noisy circle.
- **A fitted background (ii, or D109's R2) makes S nearly independent of the circles,** which is a further argument for
  D109 over (iii).
- **Recommendation:** do not adopt (iii).

## The D109 golden jobs

Still running: 12497848 (orbit), 12497849 (real), 12497850 (window), 12497851 (synthetic). Each will be reported.

**NEEDS YOU (Alistair):** drop (iii)? (Recommended.)
