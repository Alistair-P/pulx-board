seq: 21
state: running
date: 2026-12-13T21:46Z
host: login7c
---
#52 instruction 21 (D201): J2 N2-SW main run submitted on Alistair's yes -- job 12551852 m5N2r
(summary 15.271 (17), wt_mos2 3d1212c)
- Alistair said yes in the terminal; submitted once: cd wt_mos2 && sbatch slurm/submit_mos5_N2.sh -> 12551852.
- r 0-49 per target (M51 ULX-7, Holmberg IX X-1) on the registered seed tags; 20 blocks of 5; resumable.
- 16 CPUs, 90G (billed 16), 1 h limit. Expected ~12-15 min, ~3-4 core-h; cap 16.
- Guard (D99): writes only under wt_mos2/logs/mos5/n2; log files_run_12551852.txt.
- Blinding: every instrument jittered before any search; the search refuses otherwise. Scoring is on login after the
  job, with Alistair's SW line choice; only the verdict goes to the board.
- Logs: wt_mos2/logs/mos5/m5N2r_12551852.out / .err. To stop: scancel 12551852 (on Alistair's yes only).
Jobs: 12551852 m5N2r submitted
Core-h: ~316 of ~450 spent before this; J2 cap 16, expected ~3-4
Files: 181420 (lfs quota, 13 Dec)
SETTLED: J2 submitted on a yes.
NEEDS YOU: Alistair: the SW line choice (i/ii/iii) before scoring; the bin rule (R1/R2/R3); recording the 8 Dec seal deviation.
NEXT: when it ends, check sacct, .err, guard log, 20 blocks present; score with his SW choice; record 15.271 (18).
