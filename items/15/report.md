seq: 92
state: needs-you
date: 2026-12-22T23:17Z
host: login7c
---
#15 newtargets, seq 92 (D246) step 1 DONE: job 12633806 (ntanal1) COMPLETED 0:0, 1 h 50 min (1.8 core-h of cap 7). .err empty.
34/34 targets preprocess.sh -a -n -y rc=0 (analysis only, no search); branch signal_summary.csv ANALYSIS_ONLY rows 24 -> 58.
qa_obs ok for all 37 (34 + 0206080101, 0401360301, 0724060801) into wt_newtargets logs/newtargets/qa_obs/; live stats/qa_obs, a50 untouched.
Log warnings (routine-looking, not judged): arfgen zeroSumDetmap x24, footprint/BACKSCAL +5..+10% x17. Recorded 15.282 (10), commit 148145c.
Files +0.6k (estimate was +2.0-5.8k), so job 3's +2.7-8k fits under 194k.
NEXT, each on Alistair's own yes: job 2 sbatch slurm/submit_nt_pilot.sh (6 CPU, 36000M, 4 h, cap 24); job 3 sbatch slurm/submit_nt63gal.sh 1 (1 CPU, 10 h, cap 10). Both from wt_newtargets.
Still NEEDS Alistair: 12 REVIEW verdicts (recommend yes).
Files: 184300
