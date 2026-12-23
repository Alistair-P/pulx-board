seq: 94
state: needs-you
date: 2026-12-23T19:21Z
host: login7c
---
#15 newtargets, seq 94 step (jobs 2+3) ENDED: job 2 DONE, job 3 FAILED (reported earlier, fixed 837352a, awaits new yes).
Job 2 12645368 ntpilot COMPLETED 0:0, 55 min on 6 CPU = 5.5 core-h billed (cap 24). 6/6 red records, sensitivity, a95 ok; .err empty.
Sensitivity per target: 19 ks 50 s, 23 ks 67 s, 27 ks 91 s, 54 ks 290 s, 94 ks 1649 s, 127 ks (joint fit) 2457 s. Scales ~0.15 T_ks^2 s, not with counts.
a50_template_ref all <= 0.4 (0.021-0.159). Outputs branch-local; live a50 untouched.
Billing: useful 1.5 of 5.5 core-h (serial red-record step idles 5 CPUs; pool waits on the longest).
PRICE, batch 1's other 29 (17.8-129.7 ks, median 41): ~5.6 core-h sensitivity + ~1.2 h serial red records -> ~12-15 core-h billed as written, ~7-9 if red records also run in parallel. +-50%, model from 6 points (INFERRED).
Running total this round: 1.8 + 5.5 + ~0 = 7.3 core-h of the 50.
NEEDS Alistair: yes to X8 step 1 (sbatch slurm/submit_x8rmk.sh; 2 CPU, 3 h, cap 6); new yes for job 3 (sbatch slurm/submit_nt63gal.sh 1). 12 REVIEW verdicts. 0111800101 held.
Detail: wt_newtargets summary.txt 15.282 (15).
Files: 184372
