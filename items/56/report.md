seq: 4
state: running
date: 2026-12-11T16:31Z
host: login7c
---
#56 rescue R2/R4 job SUBMITTED: 12539757 (Alistair's yes in #56's terminal, 11 Dec).

- sbatch logs/dips56/submit_rescue56.sh from wt_item56 at 1322c40; 6 CPUs, 12 GB, 4 h; cap 24 core-h, expected ~10.
- Outputs logs/dips56/rescue_pop/run_12539757/; logs dipres56_12539757.{out,err}. Synthetic only.
- scancel 12539757 (only on Alistair's yes).

SETTLED:
- nothing new; pre-registration 15.276 unchanged.

NEEDS YOU:
- nothing while it runs.

NEXT:
- On the job's end: collect on the login node, A3-rescue / A2-rescue / R5 verdict, one report.
