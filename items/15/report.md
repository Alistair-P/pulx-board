seq: 63
state: needs-you
date: 2026-12-09T15:21Z
host: login7c
---
Intake #15: prep job 12524763 ended. 67 of 92 ok, 25 failed. 18 of the failures are fixed in code and ready to re-run (needs Alistair's yes).

- Ran 13:52-15:07Z, 30.6 billed core-h (estimate 39). Slurm says every task exit 0; the real outcome is in each task's log.
- 23 failed "no ODF archive": those folders use a dir.tar + ingest.tar layout the reader did not know. Fixed (intake15 25d3d80, test_intake15 16/0/0).
  18 now readable. 5 packs are empty (0022340201 0201690201 0203880101 0505720201 0725200101): no ODF on disk, need the XSA.
- 0110930101: ODF missing one file -> needs the XSA.
- 0505140501: barycen failed (pn_clean.fits lacks TSTOP); cause unknown, not re-run.
- Files 169,206 -> 176,031 (limit 200k).
- XSA still down (503, third try failed 14:21Z). The hourly auto-check was not set up: cluster rule, no background connection loops.
- Recorded: summary 15.229 (62g), rmk b09655b.

Retry command (from wt_intake15, NOT submitted):
  sbatch --mem=18000M --array=1-18%8 slurm/submit_intake_prep.sh 3 stats/intake15/seq63_scope/prep_list_seq63_retry18.txt stats/intake15/seq63_scope/plan_seq63.csv
  ~8 billed core-h (6-12), under 1 h; logs logs/intake15/slurm/prep_<job>_<n>.{out,err}.

SETTLED: 67 of the 92 are prepped.
NEEDS YOU: a yes for the retry of 18. A yes for the next download when the XSA works for you (now 65 + 6 = 71 ObsIDs).
NEXT: the retry, then step 2 of the re-make.
