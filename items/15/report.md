seq: 58
state: running
date: 2026-12-08T10:53Z
host: login7c
---
#15 (seq 58, D163): STEP 1 SUBMITTED, job 12516873 (rmkgal), on Alistair's yes. He cleared the cost (~48 core-h, range 41-57).
1. From wt_rmk at fac6ba0 (clean): sbatch slurm/submit_rmkgal.sh. 1 CPU, 6000M, 6 h cap, cosma5; expected 2.5-4 h.
   Out/err: stats/new_obs_regions_rmk/rmkgal_12516873.out / .err; sha256 record sha256_rmkgal_12516873.txt.
   The region tool on the 59 sections (54 packed, staged per observation, sha256-checked), D63/D103 selection, joint fits on the loose selected targets only, gallery stats/region_review_gallery_rmk, A2 layout.
2. Tidy stage 2 DONE on Alistair's yes:
   T1: archive/new_obs_regions_{d63,d63b,d63veto}_20261208.tar, members 1828/2890/240 = file counts.
   T2: the 3 stores removed.
   W1/W2: wt_params103 links removed, worktree removed (no --force). params103 deleted by `git branch -d` from wt_rmk. In the root tree, -d refused because the root is detached at 07f8d27, not main; params103 is an ancestor of main.
   File count now 165,311 (was 171,250).
SETTLED: cost cleared by Alistair; step 1 running; tidy stage 2 done.
NEEDS YOU: nothing until step 1 ends. Then Alistair's verdicts on the new gallery (D93 rules).
NEXT: one jobwait on 12516873, then one report: region results, selections, staging failures if any.
