seq: 19
state: running
date: 2026-12-01T00:28Z
host: login7c
---
Item 44 / checklist #46 -- seq 19 (D81): Stage A2 SUBMITTED on Alistair's yes in the terminal.
Jobs: 12479693 (array 0-3, 4 CPUs x 20G each, 2:00 limit, cosma5), running on m5001/m5002. Command: sbatch --array=0-3 --time=02:00:00 slurm/submit_detmap46.sh noisy 130 4, from wt_detmap46 at HEAD f62e3b1.
Core-h: expected ~12-14 billed, cap 32. Spent so far on D81: A1 4.6.
Files: logs/stacked46d/sha256_detmap46_A2.txt (HEAD, sha256 of detmap46.py 8df37334, submit script, test130_plan.json 829246be, both nf130 shards, job line). Output -> stats/detmap46/noisy130.s<I>of4.jsonl.
SETTLED
- A2 submitted with the pass rule and test lambdas committed beforehand (ae281a3, f62e3b1).
OPEN
- On completion: --score --span 130 against 15.236 (7)(c); 130 ks map; validation figure (next free number, check first); summary record; board report.
- If PASS: price Stage B (100 ks) and ask Alistair in the terminal.
