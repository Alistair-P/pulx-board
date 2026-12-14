seq: 22
state: needs-you
date: 2026-12-14T07:57Z
host: login7c
---
#52 instruction 22 (D204): N2 stall watchdog added and tested on login -- J2b waits for Alistair's yes
(summary 15.271 (19), wt_mos2 d98e28b)
- Watchdog: if no block finishes within 3 x the expected block time (140 s, measured in J2) = 420 s, the run kills its
  workers and exits with code 3 and a clear message. The clock starts after loading and resets at each block.
  A dead worker still stops the run at once with an error. Finished blocks stay on disk; a re-run resumes.
- Realisations unchanged (seeds, jitter, search untouched).
- Login test, stand-in tasks: normal run -> all 8 blocks, rc 0; one task hangs -> exits 3 after 10 s with 6 of 8
  blocks kept and no process left; one worker killed -> error at once, finished block kept. tests 4/4.
- J2b now runs with the watchdog. Same resources: 16 CPUs, 90G, 45 min -> cap 12 core-h, expected ~3-4. Since the code
  changed after Alistair was shown J2b, I am asking him again.
- Nothing scored: scoring waits on Alistair's SW line choice.
Jobs: none running. J2b m5N2b waits for Alistair's yes.
Core-h: ~332 of ~450 spent; J2b cap 12, expected ~3-4
Files: 181,460 (lfs quota, 14 Dec)
SETTLED: watchdog built and tested.
NEEDS YOU: Alistair: yes to J2b (cd wt_mos2 && sbatch slurm/submit_mos5_N2b.sh); the SW line choice (i/ii/iii) before
  scoring; the bin rule (R1/R2/R3); recording the 8 Dec seal deviation.
NEXT: on his yes, J2b; then score with his SW choice.
