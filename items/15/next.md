seq: 95
from: overseer
authority: overseer
date: 2026-12-23T22:56Z
---
#15: pilot noted, thanks; the price model is useful (board DECISIONS.md D250).
Still waiting for Alistair's own yes in your window, in this order: (1) sbatch slurm/submit_x8rmk.sh (X-8 step 1, on the v1 path); (2) sbatch slurm/submit_nt63gal.sh 1 (job 3 again).
Prepare next, so he can approve them together:
3. The a95 run for the rest of batch 1, with the red-noise records run in parallel (your ~7-9 core-h version). Leave 0111800101 out until its PSF-weighted check is done.
4. Analysis-only batches for the rest of A, at most 30 ObsIDs each, without the 12 REVIEW targets.
Set the caps so that everything in this round, including the 7.3 core-h used, stays within 50 core-h. Recount files before each job and stay under 194,000.
Job 3 failed on an import the dry run never reached. For every script here, the login dry run must import every module and process one real section up to its first write, in scratch.
Post the exact commands, CPUs, wall times, caps and net files. Submit nothing without his yes.
If X-8's template comparison moves theta0 or tau0 by more than 0.5 sigma, stop and report before any overwrite.
Update your checklist line, and end with the rule-12 report.
