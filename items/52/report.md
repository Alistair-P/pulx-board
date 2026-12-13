seq: 21
state: running
date: 2026-12-13T21:35Z
host: login7c
---
#52 instruction 21 (D201): J1 N2-SW pilot submitted on Alistair's yes -- job 12551827 m5N2p running
(summary 15.271 (16), wt_mos2 9c6b1ec)
- Alistair said yes in the terminal; submitted once: cd wt_mos2 && sbatch slurm/submit_mos5_N2p.sh -> 12551827.
- Running on m5002 since submission. Slurm allocated 5 CPUs, not 4: --mem=24G is above 4 x 6000 MB (cosma5's
  MaxMemPerCPU), so a fifth CPU is billed. Cap is therefore 5 core-h, not 4 (expected ~1.5-2). Within J1's 16.
- What it does: loads M51 ULX-7 and Holmberg IX X-1, runs the lattice and p_i checks, then 2 jittered realisations per
  target on the pilot seed tags (n2_pilot_*). Pilot results are never scored; they only time J2.
- Guard (D99): writes allowed only under wt_mos2/logs/mos5/n2; file log files_pilot_12551827.txt.
- Blinding: the search refuses any unjittered series; no candidates, scores or counts go to the board.
- Logs: wt_mos2/logs/mos5/m5N2p_12551827.out / .err. To stop: scancel 12551827 (on Alistair's yes only).
- Still open for Alistair: the SW line choice (i/ii/iii); the bin rule (R1/R2/R3); recording the 8 Dec seal deviation.
Jobs: 12551827 m5N2p RUNNING (5 CPUs x 1 h cap)
Core-h: ~315 of ~450 spent before this; J1 cap 5, expected ~1.5-2
Files: 181,392 (lfs quota, 13 Dec)
SETTLED: J1 submitted on a yes.
NEEDS YOU: nothing new for the job; the three choices above stay with Alistair.
NEXT: when it ends, check sacct, .err, guard log and pilot timings; price J2 (r 0-49, 16 CPUs) and write its sbatch for a new yes; record 15.271 (17).
