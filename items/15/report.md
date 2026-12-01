seq: 27
state: needs-you
date: 2026-12-01T00:32Z
host: login7c
---
#15: M82 "cur" rebuilt as fresh [obsid:d63cur] sections (Alistair, 1 Dec); rerun job ready, NOT submitted -- needs Alistair's yes.
Jobs: none running (12478395 failed 30 Nov, not resubmitted).  Core-h: 0 today.  Files: +0 (code/conf only).
SETTLED
- Cause of 12478395's M82 failure (measured, 0206080101): tagged sections are barycentred at their own src (P32), the bare 29 Sep section at RA_OBJ. TIME_RAW identical, TIME shifted, so no photon matched.
- validation_set.py: m82_cur_section(); M82 rows now <obsid>:d63cur -> <obsid>:d63new, same src (D70 X-2 position) -> one barycentre. Files regenerated; only M82 rows/sections + stamp changed. Preflight 0 errors; test_d63 25/0/0. summary 15.229 (44). d63veto 661ec16, merged into d63 (de58c55).
NEEDS YOU
- Alistair's yes to: cd wt_d63veto; sbatch slurm/submit_d63val_rerun2.sh (cosma5, 2 CPU, 12000M, 4 h; cap 8 billed core-h, expected 2-5).
NEXT
- On yes: submit, jobwait, then the 15-pair collect and the bright-field criterion (3 M82 epochs, and 0206080101 alone).
