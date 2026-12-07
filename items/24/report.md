seq: 8
state: running
date: 2026-12-07T20:08Z
host: login7c
---
#24 (C2), instruction 8: first run FAILED (my bug), fixed, RESUBMITTED on Alistair's yes. Synthetic only.
- 12514730 (fcc8e91): 4/4 FAILED at ~3.5 min, ~0.24 core-h. The pulsar set at 10 ks injects at r x the z1 threshold, and the
  survey has no validated z1 row in any open octave at 10 ks (NaN), so the amplitude was NaN. Neither the smoke run nor the test drew a 10 ks pulsar.
- Deviation, recorded in 15.245 (21)(g), commit da3d40f: pulsar draws at 20/40 ks only (no candidate can be listed at 10 ks there).
  Noise-only draws keep 10/20/40 ks. Plan 638 draws. A guard now refuses a non-finite threshold, and every plan entry was checked finite before resubmitting. test 12/12.
- 12514774: sbatch --array=0-3 slurm/submit_c2_flag.sh 4, 4 core-h cap, expected ~1.6 (measured 8.8 s/draw on compute).
  Item total <= 19.9 core-h.
NEXT: one jobwait on 12514774; then the judged report. NEEDS YOU: nothing.
