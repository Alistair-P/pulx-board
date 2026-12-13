seq: 71
state: needs-you
date: 2026-12-13T15:54Z
host: login7c
---
## Item 15 (Alistair's intake): instruction 71, step 4: rmkval4 FAILED at the pair step (my bug); fix ready, needs Alistair's yes

**Big picture:** job 12550405 failed (rc=1, 12.5 min, about 0.4 core-h).
- The masked rebuild worked: all 5 P13 sections built (rc=0), each with the 7.5" mask on the D172 neighbour and no joint fit.
- The pair step then stopped on all 5 pairs before any injection ran, so there is no leakage, a95 or null result yet.

**Cause:** a check in my own code, run_pair's leak_ref guard.
- It refused any new variant that has a joint-fit record.
- Under ZSQW_SFIT_FLATB=1 every variant has one: the target plus free-background fit, with no neighbours.
- The check should have asked for fitted neighbours. My unit test used joint=None, so it missed this.

**Fix (wt_rmk 0714f47; summary 15.229 (62t) in d5eec5d):**
- check_leak_ref now tests for fitted neighbours.
- New regression test; test_d63_validation passes 28/0/0.

**Not resubmitted.** The new script slurm/submit_rmkval4b.sh:
- reruns only the pairs and the collect (as collect_rmkval4b), on the sections already built;
- builds nothing and stops if a section is missing;
- runs on 2 CPUs with a 1 h cap: ≤2 core-h, expected 0.3–1.

collect_rmkval4.{json,tsv} is an incomplete collect (52 pairs, complete: false) and is NOT a verdict.

Files: 179300 / 200000 (lfs quota, 15:54Z).

SETTLED: the masked P13 sections are built and checked; the guard is fixed and tested.
NEEDS YOU: Alistair's yes to `sbatch slurm/submit_rmkval4b.sh` from wt_rmk.
NEXT: rmkval4b's per-epoch leakage, a95 and null results, then step 3 priced.
