seq: 94
state: needs-you
date: 2026-12-23T18:31Z
host: login7c
---
#15 newtargets, seq 94: job 3 FAILED; job 2 running; X8 re-make step 1 prepared (not submitted).
Job 3 12645369 (nt63gal set 1): FAILED in 5 s, exit 1, ~0 core-h. ModuleNotFoundError 'ulxregions': my wrapper seq63_gallery.py loads gallery_d63 via a helper that restores sys.path, dropping the region tool's folder. My dry run never imported the tool (missed). Reproduced on login and fixed (837352a); nothing written but logs and an empty gallery folder. Not resubmitted: needs Alistair's new yes.
Job 2 12645368 (ntpilot) RUNNING; one jobwait covers 12645368 + 12645369.
X8 0943790101 (Alistair: "Update X8's products"): step 1 = sbatch slurm/submit_x8rmk.sh from wt_newtargets (44b5549): 2 CPU, 12000M, 3 h; cap 6 core-h, expected 0.4-2; net files +0.2-0.4k.
  Regenerates products into a NEW targets/rmk_x8d248/ (current section, joint fit, analysis only); dir/ listed before/after (any change stops it); isolated stage A for X8 only + template vs template_rmk_d in sigma, with a control that rebuilds template_rmk_d to 1e-12 first. Writes nothing in production.
  Step 2 later on login, own OK: archive dir/'s 13 replaced files to archive/pre_x8rmk_<date>/, install, replace the stage-A npz; template.npz only on Alistair's call; then X8's a50/red record/qa stale (#37/#38).
NEEDS Alistair: yes to sbatch slurm/submit_x8rmk.sh; new yes to resubmit job 3 (sbatch slurm/submit_nt63gal.sh 1, unchanged resources). 12 REVIEW verdicts pending; 0111800101 held.
Detail: wt_newtargets summary.txt 15.282 (13)-(14).
Files: 184339
