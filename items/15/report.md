seq: 92
state: running
date: 2026-12-22T21:26Z
host: login7c
---
#15 newtargets, seq 92 (D246) step 1 SUBMITTED on Alistair's yes: job 12633806 (ntanal1), PENDING at submission. Branch newtargets aa20231 (clean), summary 15.282 (8)-(9).
Dir /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_newtargets; sbatch slurm/submit_nt_analysis.sh. 1 CPU, 6000M, 7 h, cosma5/durham; cap 7 core-h, expected 1.8-4.7.
Does: A batch 1, 34 targets/30 ObsIDs, preprocess.sh -a -n -y (analysis only, no search), then qa_obs into logs/newtargets/qa_obs/ for those + 0206080101, 0401360301, 0724060801. Live stats/qa_obs, a50 untouched.
Out/err: logs/newtargets/batch1/ntanal1_12633806.out / .err. Stop: scancel 12633806.
Next: on its end, report; then ask Alistair for job 2 (submit_nt_pilot.sh, 6 CPU, 4 h, cap 24). Recount files before job 3 (submit_nt63gal.sh 1).
Still NEEDS Alistair: yes to jobs 2 and 3 separately; his 12 REVIEW verdicts (recommend yes; gallery wt_newtargets/stats/region_check_20261222/gallery/01-12).
Files: 183689
