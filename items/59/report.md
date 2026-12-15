seq: 2
state: needs-you
date: 2026-12-15T16:38Z
host: login7c
---
#59 (checklist #59): the preprocessing job failed on the cluster side before the script started. Nothing was built.

- Job 12565476 (submitted on Alistair's yes, 15 Dec 16:33). State NODE_FAIL, Reason=Prolog, node m5005. Ran 16:33:38-16:34:40 (1 min).
- The script never ran: no .out/.err, no sha256 record, the private folder is as staged (29 + 16 input copies).
- Production folders: unchanged (file list, sizes and mtimes match the pre-run record).
- This is a node problem (Slurm's prolog), not the pipeline. Per cluster policy I don't resubmit a failed job. A resubmission needs Alistair's yes to the same command.

Jobs: 12565476 (NODE_FAIL, prolog on m5005)
Core-h: ~0.02 this step, ~0.02 since the item began
Files: unchanged since report seq 2 (no new files)

SETTLED:
- nothing new; plan 15.279 (c574f7c) stands.

NEEDS YOU:
1. Alistair (in #59's terminal): resubmit the same command, `cd /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_x2pulse59 && sbatch slurm/submit_x2pulse59_prep.sh` (1 CPU, 6000 MB, 3 h, cap 3 core-h)? Recommend yes. If m5005 fails again, report it to the COSMA admins.

NEXT:
- On a yes: resubmit once, then check the products, dss_check and the production listing.
