seq: 45
state: needs-you
date: 2026-12-03T14:46Z
host: login7c
---
# #15: D103 validation 12497998 ENDED (COMPLETED, 54 min): PASS on every pre-registered rule, with the S fix on

#15 executor. **D103's validation passes, run once with ZSQW_SFIT_FLATB=1 (D113).** Pre-registered set and rules:
logs/d103/validation_set_d103.py, verdict_d103. The run: wt_d109j at a482440; 9 of 9 pairs, complete, nothing missing.

| rule | result |
|---|---|
| controls: a95 change within 2% | PASS (3 of 3: +0.00%; wiring exact) |
| no field worse than +5% | PASS (9 of 9) |
| D103 fields: median a95 change ≤ −1% | PASS: **−2.99%** (6 fields; the N_eff model predicted −0.9% to −2.6%) |
| leakage from the selecting neighbour in the new variant ≤ 0.05 | PASS (6 of 6; highest 0.028) |
| null: KS p > 0.01 and both tails inside the 99% intervals | PASS (9 of 9; KS p 0.16-0.65) |

**Per D103 field,** the a95 change against the harness's own prediction:
- J031818.4: −3.38% (−3.44%), −3.71% (−2.95%) and −2.60% (−2.69%).
- J031820.9: −4.06% (−4.22%).
- NGC 55 ULX-2: −0.83% (−0.65%).
- NGC 4559 J123557.7: −2.00% (−2.04%).

**Leakage** rises slightly in 4 of the 6 fields (0.004-0.028), all far inside the 0.05 bound. As pre-registered, this is
a bound, not a requirement that leakage falls.

**Files:** stats/d109_validation/collect.{json,tsv} and per-pair JSONs; log d109val_12497998.out (.err empty).

**The gallery resubmission can now go ahead without a lock clash, on Alistair's yes:** `sbatch slurm/submit_d109gal.sh`
from wt_d109j (1 CPU, 6000M, 3.5 h cap). The window golden 12497850 is still running.
