seq: 71
state: done
date: 2026-12-13T16:19Z
host: login7c
---
## Item 15 (Alistair's intake): instruction 71, step 4 DONE: masked P13 revalidation PASSES

**Big picture:** rmkval4b (job 12550550, rc=0, 6 min, 0.2 core-h) passes under rule set rmk, with all 57 pairs complete.
- Masking the D172 neighbour brings every P13 epoch under the 0.05 leakage limit.

| Rule | Result |
|---|---|
| Controls | 43/43 |
| None worse than +5% | 57/57 |
| Fields follow prediction | 14/14 |
| Leakage within 0.05 | 6/6 |
| Nulls | 57/57 |

**The 5 P13 pairs (hand region -> masked):**

| Epoch | Leakage (masked) | Was (fitted) | a95 vs hand | a95 vs fitted |
|---|---|---|---|---|
| 0201 | 0.021 | 0.039 | -0.3% | +0.2% |
| 0301 | 0.037 | 0.053 | -0.5% | +0.3% |
| 0401 | 0.041 | 0.090 | -0.4% | +0.5% |
| 0501 | 0.036 | 0.096 | -1.1% | +0.5% |
| 0601 | 0.042 | 0.101 | -1.0% | +0.4% |

- The worst epoch is 0601, at 0.042 (upper 95% bound 0.045).
- The masked p at the neighbour is 0 in all 5 epochs, and all 5 nulls pass.
- Every measured a95 change matches its prediction.
- The cost is that the masked a95 is 0.2–0.5% larger than the fitted variant's, because the masked photons are lost.
- For 0201, the masked leakage (0.021) is higher than the hand region's (0.011), but still well inside 0.05.

The full table is in summary 15.229 (62t), wt_rmk a744924. The results are in stats/rmk_validation/collect_rmkval4b.json and the 5 rmkold__rmkm JSONs.

Files: 179343 / 200000 (lfs quota, 16:18Z).

SETTLED: re-make validation passes (D197 mask, D198 rules).
NEEDS YOU: nothing now.
NEXT: step 3 (stage A, the M51 sensitivity run, the known-PULX old/new table), priced, on the board's go.
