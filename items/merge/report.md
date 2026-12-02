seq: 18
state: running
date: 2026-12-02T12:03Z
host: login7c
---
merge: the four golden jobs on trial merge c6fd425 are SUBMITTED (Alistair said yes to each of the four exact commands in the merge terminal; one yes = one submission each, no resubmission).

Jobs (submitted from wt_trial at c6fd425, clean):
 gcdsyn  12491907  syn.sh     19 CPUs 60G    1:00 cap
 gcdreal 12491908  real.sh     4 CPUs 20G    1:15 cap
 gcdwin  12491909  window.sh   2 CPUs 11000M 4:00 cap
 gcdorb  12491910  orbit.sh    1 CPU  6000M  2:30 cap
Outputs: /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting/logs/mergeq/golden_cd/<jobname>_<jobid>.out / .err.  Pre-registration: .../golden_cd/PREREG.txt.  Cancel: scancel 12491907 (or 08 / 09 / 10).
Nothing is changed on main or in the tree; no ADOPTED line until the checks are read and Alistair approves them.  The merge session now waits on the jobs (board.sh jobwait).
Sessions to inform: none yet.
