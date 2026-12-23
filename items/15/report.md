seq: 94
state: running
date: 2026-12-23T18:24Z
host: login7c
---
#15 newtargets, seq 94: Alistair's yes to jobs 2 and 3 ("Yes for job 2 and 3", 23 Dec). Both SUBMITTED from wt_newtargets at acb0de3 (scripts unchanged since aa20231, tree clean).
Job 2: 12645368 ntpilot (a95 pilot, 6 targets): 6 CPU, 36000M, 4 h; cap 24 core-h, expected 1.3-10. Out/err logs/newtargets/pilot/ntpilot_12645368.out/.err. scancel 12645368.
Job 3: 12645369 nt63gal (seq 63 set 1, 60 targets/30 ObsIDs): 1 CPU, 6000M, 10 h; cap 10, expected 2-6. Out/err stats/nt63_regions/nt63gal_12645369.out/.err. scancel 12645369.
Caps with job 1 (1.8 used): 35.8 core-h max of 50. Files 184,299 before; job 3 +2.7-8k stays under 194k.
X8 0943790101: Alistair decided "Update X8's products" (option a, re-make). Preparing it now by the rmk route (isolated stage A + template comparison before any production overwrite); its sbatch and the archiving step get their own yes.
Still pending: 12 REVIEW verdicts (out of every script); 0111800101 held for its PSF-weighted check.
Files: 184299
