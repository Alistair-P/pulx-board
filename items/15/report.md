seq: 30
state: needs-you
date: 2026-12-01T16:05Z
host: login7c
---
#15: d63gal4 12484582 FAILED (rc 1, 46 s, 0/3 drawn) -- all three ObsIDs are #41-packed; not resubmitted. Needs Alistair.
Jobs: 12484582 failed. Core-h: ~0.01. Files: +0 (gallery index rebuilt, 3 rows NOT DRAWN).
SETTLED (15.229 (49), d63 4dcd8e1)
- Cause: "no pn ImagingEvts.ds found" for 0200670401, 0401360301, 0943790101. dir/ keeps the products, but the epproc event lists are in <obs>/<obs>.tar (#41 pack): 84 files/704 MB, 368/1.8 GB, 798/5.6 GB. I did not check the packing before asking for the job -- my miss.
- Nothing else changed; the other 147 gallery rows are as before.
NEEDS YOU (Alistair)
- OK to restore the 3 tars in place (1,250 files, ~8 GB; same method as the M82 restore on 30 Nov)? Quota ~143k + 1.25k of 200k.
- Then a yes to resubmit the same job: cd wt_d63; sbatch slurm/submit_d63gal4.sh (cosma5, 1 CPU, 6000M, 1 h).
NEXT
- On both yeses: restore, submit, report the NGC 6946 X-1 verdicts and X8's neighbours; then stage NGC 6946 X-1 (D88).
