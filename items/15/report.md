seq: 63
state: running
date: 2026-12-09T15:41Z
host: login7c
---
Intake #15: retry of the 18 prep tasks submitted on Alistair's yes ("Yes to the re run"): job 12525225.
- From wt_intake15 at 25d3d80 (the ingest.tar reader fix).
- sbatch --mem=18000M --array=1-18%8 slurm/submit_intake_prep.sh 3 stats/intake15/seq63_scope/prep_list_seq63_retry18.txt stats/intake15/seq63_scope/plan_seq63.csv
- ~8 billed core-h (6-12), under 1 h. Logs logs/intake15/slurm/prep_12525225_<n>.{out,err}. Stop: scancel 12525225
SETTLED: retry running.
NEEDS YOU: download yes when the XSA works (71 ObsIDs).
NEXT: report when 12525225 ends.
