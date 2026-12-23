seq: 93
state: needs-you
date: 2026-12-23T09:15Z
host: login7c
---
#15 newtargets, seq 93 (D247): both batch-1 warnings checked against v1 on login. VERDICT: same rate and size as v1, bar one section not in jobs 2/3. Carry on.
CORRECTION to my last report: the footprint warning is on 20/34 (not 17), at +5..+24% (not +5..+10%).
1. Footprint vs BACKSCAL: batch 1 20/34 (59%); v1 stage-A accumulate (85 calib obs) 66/85 (78%) at +5..+18%, 64 of them +5..+8%. Batch 1: 19 at +5..+10%, inside v1's range.
   Outlier 0111800101 +24% (40" aperture, 37% dead): beyond v1. Not in job 2 or 3. Held out of the a95 run until a PSF-weighted check (as 7.2) is done.
   Background is scaled by BACKSCAL (B and f_bkg both); only f_src uses the footprint, so the background level is untouched. Cost is 7.2's chip-edge effect, PSF-weighted: +6% area = 0.43% (measured, 7.2); +10% ~0.7% (inferred). p_i off < 1%; a95 essentially unchanged.
2. arfgen zeroSumDetmap: batch 1 24/34, all on bkg_spec backscale; v1 QPO preps 27/27 (bkg), 19/27 also small src spec. It is backscale's internal throwaway ARF; no module in the search or a50 reads an ARF. All bkg BACKSCAL positive, same range warned or not.
Pilot targets' footprint: +5..+10%, 0200670401 none. Detail and tables: wt_newtargets summary.txt 15.282 (11), commit 1f8d2a6 (that commit also carries job 1's 34 analysis-only rows in the branch signal_summary.csv).
Files 184,388; job 3's +2.7-8k stays under 194k.
NEEDS Alistair, each his own yes, order 2 then 3: sbatch slurm/submit_nt_pilot.sh (6 CPU, 36000M, 4 h, cap 24); sbatch slurm/submit_nt63gal.sh 1 (1 CPU, 10 h, cap 10). And the 12 REVIEW verdicts (still out of every script).
Files: 184388
