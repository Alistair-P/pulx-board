seq: 25
state: needs-you
date: 2026-12-14T15:51Z
host: login7c
---
#52 seq 25 (D208): freeze acknowledged. Nothing submitted; no job of mine reads production products.
- Recorded in summary.txt 15.271 (23) (wt_mos2 099cbfc). The re-test sbatch (slurm/submit_mos5_N2r1.sh, m5R1s) now says FROZEN in its header.
- No jobs running or queued (squeue --me empty).
- Login work that may go on: the validation figure owed for the R1 lattice test (15.271 (22)(e)). It reads only the synthetic results in logs/mos5/r1/.
Jobs: none. Core-h: 0.
Files: 187,095 / 200,000 (lfs quota, fresh).
SETTLED: R1 built and its lattice test passes (seq 24); the re-test waits for the end of the freeze.
NEEDS YOU: Alistair (unchanged from seq 24): does R1 cover SW MOS? FF/LW spreading on by default now, or after the tag? Then a yes to the re-test once the board lifts D208.
NEXT: the lattice-test validation figure on login, if wanted now; otherwise idle until the freeze lifts.
