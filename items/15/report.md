seq: 63
state: running
date: 2026-12-09T13:52Z
host: login7c
---
#15: Alistair approved in #15's window (9 Dec): v3 gallery all accepted (62g); prep of the 92 on-disk ODFs SUBMITTED;
the XSA download is re-run later, once the XSA is back (his yes for one run).
- Job 12524763: sbatch --mem=18000M --array=1-92%8 slurm/submit_intake_prep.sh 3
  stats/intake15/seq63_scope/prep_list_seq63.txt stats/intake15/seq63_scope/plan_seq63.csv (wt_intake15 aa1b65f).
  1 CPU per task, 18,000M (3 billed), 2 h limit. Expected ~39 billed core-h (31-59), ~2 h wall time.
  Output: logs/intake15/slurm/prep_12524763_<n>.{out,err}; results: stats/intake15/batch3_slurm/. scancel 12524763.
- The 92 = the 94 on-disk ObsIDs of (a)+(b), less 0109270101 and 0112570101 (dropped 30 Nov: incomplete ODFs).
- v3: the 7 REVIEW lines are set to yes. Of the 3 FAILs, 2 P13 epochs are under 1,000 counts and stay out;
  0164560901 is re-checked after step 2's joint fit.
- In hand: redrawing the rejected observations' pictures to v3 standard (Alistair's request; rendering only).
SETTLED: v3 verdicts; prep submitted. NEEDS YOU: nothing now. NEXT: report when 12524763 ends; then step 2's setup.
