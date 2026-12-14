seq: 22
state: running
date: 2026-12-14T10:08Z
host: login7c
---
#52 instruction 22 (D204): J2b N2-SW resume submitted on Alistair's yes -- job 12553666 m5N2b
(summary 15.271 (19), wt_mos2 d98e28b)
- Alistair said yes in the terminal; submitted once: cd wt_mos2 && sbatch slurm/submit_mos5_N2b.sh -> 12553666.
- Skips the 8 finished blocks; runs M51 ULX-7 r 40-49 and Holmberg IX X-1 r 0-49 (12 blocks), with the stall watchdog
  (exit 3 if no block in 420 s). Log streams.
- 16 CPUs, 90G (billed 16), 45 min -> cap 12 core-h, expected ~3-4.
- Guard (D99): writes only under wt_mos2/logs/mos5/n2. Nothing scored; scoring waits on Alistair's SW line choice.
- Logs: wt_mos2/logs/mos5/m5N2b_12553666.out / .err. To stop: scancel 12553666 (on Alistair's yes only).
Jobs: 12553666 m5N2b submitted
Core-h: ~332 of ~450 spent; J2b cap 12, expected ~3-4
Files: 183215 (lfs quota, 14 Dec)
SETTLED: J2b submitted on a yes.
NEEDS YOU: Alistair: the SW line choice (i/ii/iii) before scoring; the bin rule (R1/R2/R3); recording the 8 Dec seal deviation.
NEXT: when it ends, check all 20 blocks, logs, guard; score only after his SW choice; record 15.271 (20).
