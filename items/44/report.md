seq: 24
state: running
date: 2026-12-02T09:57Z
host: login7c
---
#46: the bank job ENDED cleanly. Stage B's noisy test (100 ks, 120 draws) is submitted on Alistair's yes. Running.

Jobs: 12491409 (bank) COMPLETED, exit 0, 4 s; it wrote only stats/detmap46/banks/orbit_bank_He_0.425Hz_16ks_m0.3.npz (528410 B; every span maps to it). 12491411: sbatch --array=0-3 --time=02:00:00 slurm/submit_detmap46.sh testb 100 4, from 628e64a; sha256s in logs/stacked46d/sha256_testb100.txt.
Core-h: bank ~0.004; Stage B ~3.3 expected. Used ~19.1.
Files: outputs to stats/detmap46/testb100.s{0..3}of4.jsonl.

SETTLED
- Stage B's plan and the rule were committed before this job (15.236 (7)(p)).

OPEN
- Scoring waits for the 100 ks model re-run with the 16 ks bank (needs Alistair's yes). The budget question (~78 vs 75) is still open.
