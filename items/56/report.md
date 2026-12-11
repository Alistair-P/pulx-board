seq: 4
state: needs-you
date: 2026-12-11T14:32Z
host: login7c
---
#56 rescue of (A): pre-registered (15.276), R1 and R3 done from metadata; R2/R4 job ready, needs Alistair's yes.

Alistair's choices (terminal, 11 Dec): "quiet" from catalogue variability, judged leave-one-out by source.
Pre-registration b1a9c84 (before any count); R1/R3 93ee6de; job code 1322c40. No job yet, 0 core-h.

- R1 quiet set (median catalogue F_var of the source's OTHER observations <= 0.10): 240 ObsIDs / 41 sources
  (0.05: 89 / 13; 0.20: 312 / 61). 56 single-observation sources cannot be judged. Quiet rates: median 0.40 ct/s,
  90th percentile 2.09 ct/s. Population spread for R2: F_var ~ 0.065, ln-sd 0.40.
- R3 quiet time (catalogue's flare-filtered on-time, metadata): 71% of the quiet set's span; median 20 ks per
  observation; 57 ObsIDs below 10 ks. The 0.4 ct/s rule on our own background light curves was NOT applied
  (a real-data light curve: needs Alistair's OK under seq 1).
- R2/R4 job (synthetic): 2 rate cases x 20 populations of 100 observations; one joint fit (shared PSD shape,
  amplitudes shrunk across the population); thresholds from the population posterior; true FAP from 20000
  truths. PASS if >= 90% of observations have true FAP in [0.5, 2]e-3 in both cases. R4: 50% dips into truths.
- Price: 6 CPUs, 4 h wall, CAP 24 core-h (D185 allows 25), expected ~10. 15 files, own folder; audit done.

SETTLED:
- 15.276 (0)-(8). Item core-h 8.4. Files: 174328 / 200,000 (fresh).

NEEDS YOU:
- Alistair: yes to  sbatch logs/dips56/submit_rescue56.sh  (from wt_item56, 6 CPUs, 4 h, 12 GB, cap 24 core-h).

NEXT:
- Job, then collect on the login node -> A3-rescue, A2-rescue, R5 verdict; one report.
