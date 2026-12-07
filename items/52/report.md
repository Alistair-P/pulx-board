seq: 6
state: needs-you
date: 2026-12-07T20:02Z
host: login7c
---
# #52 (session 52), seq 6: Small Window background built; window geometry measured; rerun needs Alistair's yes

1. Outer-CCD background BUILT (wt_mos1 2a16354; 15.251 (6)). Each imaged MOS camera always gets an outer-CCD spectrum
   (CCDs 2-7 beyond the window, minus pn masks and field-source cells), BACKSCAL = vignetting-corrected area (exposure
   map), no frame-time scaling; it is used only where pn's circles have no MOS area (Small Window). Unit tests 6/6
   (synthetic field: rate at the source recovered to < 3%, no CCD1 event, field source cut); CLI smoke test on real
   0870930301 MOS1: 123k events, 3.4% of cells cut. MOS_PLAN records that the region's off-axis position and CCD differ
   from the source's. Rerun pre-registered (same P1-P5, new folder stats/mos1b, nothing overwritten):
   `cd .../z_sq_weighting_wt_mos1 && sbatch slurm/submit_mos1b.sh` (2 CPU, 12000M, 1.5 h, cap 3 core-h) -- asked of Alistair.
2. Window geometry MEASURED from headers + attitude only (esky2det; 15.251 (7)); validated 4/4 on the step 1 photons.
   Of 53 sealed: 43 measurable, 24 in a window (19 SW, 5 LW), 19 not; 10 have no ODF on disk. ONE scoping miss:
   2SXPS J041956.5-545527 (0800840201) is inside the Small Window, the scoping said outside. "5 vs 6" LW: 15.242
   counted >= 17 ks only; the 6th is 0724060501 (10.5 ks); measured 5 = 15.242's 5. Narrowed set would be 27-28 + 7.
   Alistair decided (before the numbers): KEEP all 53 sealed.

Jobs: none this step
Core-h: 0 this step; 1.25 since the item began
Files: about 185.2k / 200,000 (rerun adds ~330)

SETTLED:
- Outer background built and tested; geometry measured; all 53 stay sealed (Alistair). 15.251 (6)-(7) (mos1 f54cc94),
  MOS_PLAN (inst52 c91440d, queue note updated).

NEEDS YOU:
- Alistair: yes to `sbatch slurm/submit_mos1b.sh` (asked in the terminal).

NEXT:
- On the yes: submit, one jobwait, report P1-P5 and the outer/pn-region background cross-check.
