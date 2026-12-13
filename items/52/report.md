seq: 21
state: needs-you
date: 2026-12-13T23:00Z
host: login7c
---
#52 instruction 21 (D201): J2 N2-SW main run FAILED -- TIMEOUT, stalled after 8 of 20 blocks; fixed; resume waits for a yes
(summary 15.271 (18), wt_mos2 e3a8c39)
- J2 12551852 m5N2r: TIMEOUT at 1 h, 16 core-h billed (whole cap). 8 blocks written by 21:53 (M51 ULX-7 r 0-39),
  then nothing for 53 min. .err: only Slurm's time-limit line. Guard: all writes in logs/mos5/n2, 0 REFUSED.
- The .out has no progress lines: the log went through `tail`, which prints nothing when a job is killed.
- Cause, likely but UNVERIFIED: a worker died mid-task, and the pool (in-order results) waited for ever.
  Ruled out: a realisation that always hangs -- M51 r 40-44 re-run on login, 115-125 s each, all finished.
- Fix: n2.py's pool now takes results in any order and raises an error if a worker dies, instead of hanging.
  Tested on login with a killed worker: error raised, the other 9 of 10 kept. tests 4/4. The realisations
  themselves (seeds, jitter, search) are unchanged.
- J2b ready: cd wt_mos2 && sbatch slurm/submit_mos5_N2b.sh (m5N2b). Resumes: skips the 8 finished blocks, runs the
  other 12. 16 CPUs, 90G, 45 min -> cap 12 core-h, expected ~3-4. Log now streams.
Jobs: 12551852 m5N2r TIMEOUT (16 core-h). J2b m5N2b waits for Alistair's yes.
Core-h: ~332 of ~450 spent; J2b cap 12, expected ~3-4
Files: 181,456 (lfs quota, 13 Dec)
SETTLED: J2's stall diagnosed as far as the logs allow; pool fixed.
NEEDS YOU: Alistair: yes to J2b (cd wt_mos2 && sbatch slurm/submit_mos5_N2b.sh); the SW line choice (i/ii/iii) before
  scoring; the bin rule (R1/R2/R3); recording the 8 Dec seal deviation.
NEXT: on his yes, J2b; then score with his SW choice.
