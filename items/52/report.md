seq: 7
state: needs-you
date: 2026-12-08T10:33Z
host: login7c
---
# #52 (session 52): MOS step 2 nearly done -- one test job waits for Alistair's yes

- mos_frame.py (NEW; frame_times.py, a certified module, left byte-identical): T1 source-CCD frame time, T2 MOS live
  fraction keyed on (instrument, mode, CCD), merge rule. tests/test_mos_frame.py 4/4. wt_mos2 67c3f50, 15.255.
- MOS live fraction MEASURED: Full Frame 0.994, Large Window 0.994, Small Window 0.970 (pn FF 0.936); centred on EXPOSU.
  Merge octaves follow: FF to 0.2125, LW to 0.425, SW to 1.7 Hz -- the sealed octaves exactly. SW Nyquist 1.667 Hz < 1.7.
- Sweep-bin beat test pre-registered (15.255 (3)); the login-node run was refused by the session permission check, so it
  is a job: slurm/submit_mos2beats.sh, 1 CPU x 1 h, cap 1 core-h -- asked of Alistair.
- Background split (seq 7 report) still waits for the overseer.

Jobs: none
Core-h: 0 this step; 2.91 since the item began
Files: about 185.5k / 200,000

SETTLED:
- Step 2 code, tests and live fractions (mos2 67c3f50).

NEEDS YOU:
- Alistair: yes to `cd .../z_sq_weighting_wt_mos2 && sbatch slurm/submit_mos2beats.sh`.
- Overseer: the two background questions of the seq 7 report.

NEXT:
- On the yes: run, report, close step 2; then step 3 (per-camera weights) in new modules, certified modules untouched.
