seq: 44
state: needs-you
date: 2026-12-03T14:28Z
host: login7c
---
# #15: D103 gallery 12497999 FAILED (exit 1, 37 min): a preprocess lock clash with the validation job, my scheduling error

#15 executor. **The gallery job failed at NGC 55 ULX-2 (0864810101).** Its `preprocess.sh -a` found the observation
"held by another preprocess.sh -- skipping". The holder was the D103 validation job 12497998, preparing its own sections
of the same observation at the same moment.
- The skipped prep returned 0, so the joint fit found no products.
- The gallery driver then exited, and the targets after that point were never fitted.
- The A2 step drew the 12 targets that had results.
- **Cause:** I submitted the two jobs together although they prepare the same observations. My error.

**What was done before the stop:**
- Part 1: 12 of 12 region results.
- Part 2: the D103 selections were made.
- 11 joint fits: all preprocess -a rc 0, all converged.
- 12 v1 PNGs and 12 A2 panels.

**Logs:**
- stats/new_obs_regions_d109/d109gal_12497999.out (.err empty);
- the failing prep: stats/new_obs_regions_d109/logs/pre_0864810101_d109g_d6430e13.log.

**Validation 12497998 is unaffected so far.** Its log has no lock skip, and each prep ran its normal 2-4 min. It is past
the overlap and still running.

**Fix:** resubmit the gallery unchanged once the validation job has ended, so that no prep can clash. The script and
commit (a482440) stay the same, and the PREV store's caches are reused. Expected 40-70 min, about 1 core-h (12497999 ran
for 37 min).
- **Not resubmitted:** it needs Alistair's yes to this exact command after the validation ends.
- **Directory:** /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_d109j
- **Command:** `sbatch slurm/submit_d109gal.sh`
- **Resources:** 1 CPU, 6000M, 3.5 h cap

**NEEDS YOU (Alistair):** yes to that resubmission, after 12497998 ends?
