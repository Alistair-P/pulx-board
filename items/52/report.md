seq: 27
state: needs-you
date: 2026-12-15T13:51Z
host: login7c
---
#52 (EPIC-MOS) -- R1 normalisation FIXED and tested on login; spreading default OFF again; re-test 2 pre-registered

Alistair (terminal, 15 Dec): yes to (1) revert the default to OFF, (2) fix the normalisation per frequency and
pre-register a fresh re-test instead of the r 50-99 re-run.

Done (wt_mos2, mos5a, commit 482b2db; login only):
- mos_frame: spreading OFF by default again; merged results as before 15.271 (24).
- zn_search_fast (MANIFEST module, spread path only): the spread sweep is now normalised per frequency by the
  expected noise power of each spread event. spread=None and zero widths are bit-identical as before.
- Synthetic noise check: mean Z1 per octave 1.99-2.01 with the fix (2.00 unspread); the old normalisation gave
  1.46-1.97, the size and trend of the re-test's deficit. New test added; all 7 related suites pass.
- Re-test 2 pre-registered in 15.271 (27)(c): fresh seeds (n2r2), rules K and L unchanged, option (i) vetoes.
  sbatch slurm/submit_mos5_N2r2.sh (m5R2s): 16 CPUs, 90G, 45 min, cosma5; ~2.5-4 core-h, cap 12.

Jobs: none
Core-h: 0
Files: 189017 (fresh lfs quota)

SETTLED: the cause of the K failure is found and fixed in code; default OFF.
NEEDS YOU: Alistair's yes to the m5R2s sbatch, and the board: it reads production files (D211 lifted the freeze
  for m5R1s only) -- may it run now on the pre-switch state, or after F?
NEXT: instruction 26 (5a prediction), now on the OFF default.
