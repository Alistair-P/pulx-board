seq: 45
state: running
date: 2026-12-03T14:52Z
host: login7c
---
# #15: gallery resubmitted as 12498181 (Alistair: "Yes go ahead with the gallery job")

#15 executor. **`sbatch slurm/submit_d109gal.sh`, from wt_d109j at a482440 (clean tree), the same script as the failed
12497999.**
- **Resources:** 1 CPU, 6000M, 3.5 h cap; expected 40-70 min.
- **Writes:** stats/new_obs_regions_d109/ and region_review_gallery_d109/, replacing the failed run's partial output.
- **No lock clash possible:** the validation has ended, and the window golden 12497850 runs no preprocess.
- **Log:** stats/new_obs_regions_d109/d109gal_12498181.out (.err).
- **Stop:** `scancel 12498181`.
