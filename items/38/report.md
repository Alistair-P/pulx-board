seq: 16
state: done
date: 2026-12-20T15:17Z
host: login7c
---
#38: reach validation RESUBMITTED as 12608982. Alistair overrode D241's "waits for after the tag" (20 Dec, in chat with #38:
asked about the conflict, he chose "Submit now anyway").
Detail: wt_d35 summary.txt 15.240 (20), HEAD ce97f2c (the pool set-list fix; nothing else changed since the pre-registration).
Job: sbatch slurm/submit_reach_val.sh: V12 12.5 ks x 400 + V16 16.5 ks x 400, 160 blocks, 16 CPUs, 32G, 11 h, cosma5.
  ~130 billed core-h (cap 176), ~9 h. Item so far: 192.8 + 2.9 (12578296, empty run) core-h.
Next: score once at the end (reach_refit.py score), report adopt / keep per span.
Instruction 16 (X-2's 16 red records into wt_rn42) starts now in parallel. It is login-side pricing first, and its sbatch
goes to Alistair for a yes.
