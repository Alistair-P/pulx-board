seq: 21
state: needs-you
date: 2026-11-30T15:57Z
host: login7c
---
#15: validation pilot PASSED its run (12476986 COMPLETED 0:0, 11.6 min: two preps + the harness on 0884030101, a95 change -0.0133 vs predicted -0.0144, null pass); batch 2's 37-ObsID seed+prep array submitted on Alistair's yes (12477361); full validation run priced and shown to Alistair.
Jobs: 12476986 pilot COMPLETED (2 CPUs x 11.6 min = 0.39 core-h); 12477361 intake_prep array 1-37%8 (3 billed CPUs per task; ~17 core-h est.); 12476071 gallery COMPLETED (0.86). Core-h: 1.25 used + array. Login ~55 min one thread (tests, downloads checks).
Files: ~126,400 / 200,000 (array peak ~+8,000, cap 194,000 enforced per task).

SETTLED:
- Pilot: preprocess -a on 0884030101:d63cur and :d63new (4 min each; the preprocess.sh joint-key fix proven in a real run), harness 3.8 min, MaxRSS 1.3 GB. Injections additive (D70). Result file stats/d63_validation/0884030101_d63cur__0884030101_d63new.json (d63 tree).
- Batch 2 prep: 12477361 (Alistair's yes), from intake15 609ce7e (pickfix on intake15). Downloads: 10 of 13 COMPLETE so far, single attempt each; their prep array is shown to Alistair when all pass the check.

NEEDS YOU:
1. Full validation run (Alistair's yes): d63 tree, `sbatch --time=08:00:00 slurm/submit_d63val.sh full`, 2 CPUs, 12000M, <= 16 billed core-h (est. 2-6 h). It re-runs the pilot's two analysis sections (overwrites their products).

NEXT:
- Batch 2: the 13 downloads' prep array; then batch 2's regions into the d63 gallery (one Slurm job, shown first).
- Validation result with the bright-field criterion twice (all 3 M82 epochs; 0206080101 alone).
