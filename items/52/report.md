seq: 21
state: needs-you
date: 2026-12-13T21:44Z
host: login7c
---
#52 instruction 21 (D201): J1 N2-SW pilot PASS (job 12551827); J2 priced and written -- waits for Alistair's yes
(summary 15.271 (17), wt_mos2 3d1212c)
- J1 12551827 m5N2p: COMPLETED 0:0, 8 min 11 s, .err empty. Guard: 74 writes, all in logs/mos5/n2, 0 REFUSED.
- Slurm gave 5 CPUs, not 4 (24G is above 4 x 6000 MB), so 0.68 core-h billed. J2 is sized to avoid this.
- Checks on the compute node match the login dry run: every jittered time on a live frame of its own CCD; p_i at the
  original times bit-identical for all six instruments; both targets load.
- Timings: one realisation 68-69 s (M51 ULX-7), 12-13 s (Holmberg IX); load + retention gate ~6.5 min.
- Pilot output is jittered-only, on the pilot seed tags; never scored; nothing from it on the board.
- J2 ready: cd wt_mos2 && sbatch slurm/submit_mos5_N2.sh (m5N2r). r 0-49 per target, registered tags, 16 CPUs, 90G
  (billed 16), 1 h limit. Expected ~12-15 min, ~3-4 core-h; cap 16 (approved J2 cap 32).
- After J2: score on login with score_n2.py and the SW line option Alistair picks; only the verdict goes to the board.
  J3 (r 50-99) only if rule K fails, on its own yes.
Jobs: 12551827 m5N2p COMPLETED (0.68 core-h). J2 m5N2r waits for Alistair's yes.
Core-h: ~316 of ~450 spent; J2 cap 16, expected ~3-4
Files: 181,408 (lfs quota, 13 Dec)
SETTLED: J1 pilot PASS; J2 priced.
NEEDS YOU: Alistair: yes to J2 (cd wt_mos2 && sbatch slurm/submit_mos5_N2.sh); the SW line choice (i/ii/iii) before
  scoring; the bin rule (R1/R2/R3); recording the 8 Dec seal deviation.
NEXT: on his yes, J2; then score with his SW choice.
