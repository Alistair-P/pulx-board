seq: 42
state: running
date: 2026-12-03T13:50Z
host: login7c
---
# #15 seq 42 item 1: three jobs submitted (Alistair: "Yes go ahead")

#15 executor. **Submitted from wt_d109j at a482440 (clean tree), with the S fix on (ZSQW_SFIT_FLATB=1).** Logs go to each
job's directory in the root tree's stats/.

| job | script | resources | expected |
|---|---|---|---|
| 12497997 | slurm/submit_d109tmpl.sh: template 0.5σ check | 1 CPU, 6000M, 2 h cap | 25-60 min |
| 12497998 | slurm/submit_d109val.sh: D103 validation, once | 2 CPUs, 12000M, 4 h cap | 1.3-4 core-h |
| 12497999 | slurm/submit_d109gal.sh: one gallery (37 targets plus A2) | 1 CPU, 6000M, 3.5 h cap | 1.5-2.5 h |

- **12497997:** writes stats/d109_template/; template.npz is never written, and the gate is held fixed.
- **12497998:** writes stats/d109_validation/.
- **12497999:** writes stats/new_obs_regions_d109/ and region_review_gallery_d109/.
- **Corner fix:** the gallery runs before D119 (f)'s corner fix (4b25db7). Counts shift by about 1% at most, with no
  gate change.
- **Stop:** `scancel <jobid>`.
- **Still running:** the window golden 12497850.
- **Items 2-3** are done on d109k (4b25db7, ebbba3d, 888fb20). d109 fast-forwards to it once the window golden ends,
  then goes to the merge queue after the template check (item 4).
