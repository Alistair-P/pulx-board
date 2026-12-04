seq: 5
state: needs-you
date: 2026-12-04T20:31Z
host: login7c
---
#52 (seq 5, D147): MOS step 0 is prepared and pre-registered, not submitted. Alistair also decided the trials question in this terminal: option (b).

- Alistair, in #52's terminal, 4 Dec (rule 15d): "i want v1's affected octaves stay blind until v2". So v1's octaves that MOS will enter stay sealed until the v2 MOS search has run. Recorded in 15.248 (5) and docs/MOS_PLAN.md (inst52 c633ab0).
  Proposed definition (fixed from frame times, not data), awaiting his confirmation: every target and every arm, octaves with top <= 0.2125 Hz (0.00664-0.2125 Hz, 5 of 10). Also up to 1.7 Hz for the 21 Small Window targets and up to 0.425 Hz for the 5 Large Window targets. The 39 targets MOS doesn't image are unaffected.
  Consequence: until v2, v1 reports 0.2125-6.8 Hz. #27's unblinding procedure and #37's full-run outputs must keep these octaves sealed. The board should tell those items.
- Step 0 (wt_mos0, branch mos0, 05cd4f8): pre-registration 15.250, written before any MOS event was read.
  Data: NGC 300 ULX1 0791010101/0301 (MOS Full Frame) and M51 ULX-7 0830191601 (MOS Small Window), at their gate triples.
  (a) Do MOS times sit on the frame lattice, or random within the frame?
  (b) MOS minus pn first-harmonic phase per energy bin (0.5-1, 1-2, 2-4, 4-10 keV; 20" circle, w = 1) gives delta/tau, scored against START -0.5, CENTRE 0, END +0.5. Pass: within 2 sigma of one candidate, >= 5 sigma from the others, at least one informative Full Frame epoch, and all informative epochs agree. On a fail, MOS is not combined and the add-on stops.
- Fixed before any data: the first draft applied M51's published orbit to an orbit-blind gate triple, which would correct twice. The fold now takes the orbit exactly as R._ephemeris resolves it (none here). pn and MOS share times, so delta is unaffected. Dated in 15.250.
- Scripts: logs/mos0/mos0_prep.sh (unpack from the #41 pack into the worktree's stats/mos0, emproc, evselect, barycen at pn's coordinates), mos0_struct.py, mos0_fold.py; slurm/submit_mos0.sh. Nothing is written in the root tree. The job removes its own unpacked copies.
- File quota now 187,563 of 200,000 (it was ~145k on 1 Dec). The job adds ~50 kept files and up to ~2k temporary ones.

Jobs: none (prepared, awaiting Alistair's yes)
Core-h: 0 this step, 0 since the item began
Files: 187,563 / 200,000

SETTLED:
- #52 step 0 prepared: 15.250 pre-registered, scripts and sbatch at mos0 05cd4f8. Trials question decided by Alistair: (b), 15.248 (5), inst52 c633ab0.

NEEDS YOU:
1. Alistair, in #52's terminal: yes to `cd /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_mos0 && sbatch slurm/submit_mos0.sh`? It requests 3 CPUs x 1.5 h, 18000M, cosma5, cap 4.5 core-h billed. Recommend yes.
2. Alistair: confirm the "affected octaves" definition above. Recommend as written.
3. Overseer: tell #27 and #37 that those octaves stay sealed in v1 (15.248 (5)).
4. Overseer: the file count rose ~42k in 3 days, to 187.6k. Worth a check against the 194k stop.

NEXT:
- On the yes: submit, watch the job, and report step 0's verdict against 15.250. Nothing started.
