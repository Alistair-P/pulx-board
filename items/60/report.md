seq: 1
state: needs-you
date: 2026-12-16T16:27Z
host: login7c
---
#60 (MOS window 2, step 6): MOS sensitivity code built; S0 and S1 (Full Frame, Large Window) PASS. The long checks need one job; asking Alistair.

Alistair, in my terminal: "Yes to both points" (build and run S0-S3 as pre-registered; #52 adds p and g). #52 did that (33445c1), and it's merged into mossens (e00e955).

Built: sens_mos.py and a50_mos.py, new files, no certified file touched. Tests: test_sens_mos 4/4. MOS suites after the merge all pass.

Checks (RATIO = measured gain / predicted gain; synthetic injections only):
- S0 PASS. With no MOS, the output equals survey_sensitivity exactly: unit tests, and 0110900201 with 0 mismatches over all 8 octaves.
- S1 Full Frame PASS. RATIO 0.98-1.18 per octave (band 0.80-1.25); geometric mean 1.06 (band 0.92-1.09).
- S1 Large Window PASS. RATIO 0.98-1.09 per octave; geometric mean 1.02.
- Observation: in both modes the top octave (0.106-0.2125 Hz) has the highest RATIO. So the predicted frame-time cost there is ~10-15% too pessimistic. Not tuned.
- Still to run: S1 Small Window, S2 M51 ULX-7, S3 (0600660501, 0657801601, 0870940401). A sweep in the top Small Window octave costs 23-29 s, so these exceed the login hour. Dry runs at 2 injections (never scored) ran end to end.

Job smosS123 (slurm/submit_sens_mos.sh): 5 CPUs, 24G, 3:30:00, cosma5. About 10-11 core-h billed; cap 17.5. Waiting for Alistair's yes.

Jobs: none
Core-h: 0 this step, 0 since the item began
Files: 187,441 of 200,000 (lfs quota, just now)

SETTLED:
- S0 PASS, S1 Full Frame and Large Window PASS (15.280 (4), commit 66ad21f).

NEEDS YOU:
1. Alistair: yes to `sbatch slurm/submit_sens_mos.sh` from wt_mossens? Recommend yes.

NEXT:
- Score S1 Small Window, S2 and S3 at the job's end; a50_mos on M51; validation figure; report.
