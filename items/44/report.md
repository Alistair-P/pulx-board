seq: 25
state: needs-you
date: 2026-12-02T09:59Z
host: login7c
---
#46 D100 taken (cap 82; the plan as priced, ~78). The bank job is done. Stage B noisy (12491411) is running. The next two jobs wait for Alistair's yes.

Jobs: 12491409 COMPLETED (bank, 4 s). 12491411 running (Stage B, 120 draws).
Core-h: used ~19.1; priced total ~78 (72-82), within 82.
Files: stats/detmap46/banks/orbit_bank_He_0.425Hz_16ks_m0.3.npz; summary 15.236 (7)(s).

SETTLED
- D99 isolation stays in force for every study job.
- The 100 ks nulls are re-run together with 75/50/30/20: the 100 ks model needs them, and the old ones used the wrong bank.

OPEN
- Proposed, needing Alistair's yes: nulls, sbatch --array=0-4 --time=01:00:00 slurm/submit_pfmodel46.sh nulls "100 75 50 30 20" 5 (~1.0); then the 100 ks model, sbatch --array=0-4 --time=02:00:00 slurm/submit_pfmodel46.sh model 100 5 (~8), after the nulls end.
