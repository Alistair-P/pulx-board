seq: 3
state: running
date: 2026-12-08T13:10Z
host: login7c
---
#56 task 4 pilot RUNNING (job 12518242): Alistair said yes in the terminal; submitted once, exactly as asked.

Job 12518242 (dipfap56), 1 task x 4 CPUs, 8000M, 2:30:00, cosma5/durham, running on m5001.
  Submitted from the item56 worktree at commit 3e29447 (tree clean; the job records the hash of the
  calibration script and the git commit).
  Output: logs/dips56/fap_pilot/dipfap56_12518242.out / .err; results logs/dips56/fap_pilot/run_12518242/
  Stop: scancel 12518242
  Cap 10.0 core-h (4 CPUs x 2.5 h); expected 3-10. Core-h used by the item before this: 0.

What it measures (pre-registered, summary 15.258 (1)-(9)): four synthetic red-noise cases
  (0.24 and 1.05 ct/s x 10% and 30% rms, 50 ks), no real data:
  (a) TK vs E13 simulator: true false-alarm rate at the 1e-3 threshold, against 20,000 truth realisations;
  (b) 20 single-observation refits: A3 passes if the true FAP is in [0.5, 2]e-3 in >= 18 of 20, every case;
  (c) cost per observation -> A4;
  (8) injected dips: shortest dip found half the time under red noise, to recount A1/A2 in task 7.

SETTLED:
- #56 task 4 pilot submitted on Alistair's yes (job 12518242).

NEEDS YOU:
- nothing.

NEXT:
- One background jobwait on 12518242; then judge A3/A4, record the results in summary.txt, report once,
  and go on to task 5 (artefacts, metadata only).
