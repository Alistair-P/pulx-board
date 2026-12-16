seq: 28
state: running
date: 2026-12-16T11:33Z
host: login7c
---
#52 (EPIC-MOS add-on), seq 28 follow-on -- R1 validation figure 187 DONE (login, no jobs)

DONE
- 187_r1_spread.png in the shared store (rendered by name only; looked at), indexed in validation/README.md (RECORDED).
- Left: synthetic null of the spread sweep -- old normalisation down to 1.39, fixed 1.97-2.03 at every frequency
  (new data script logs/mos5/r1/fig187_null.py, 32 realisations, 6 s login).
- Middle: every lattice cell (tests 2, 3, both confirmation runs) against the pre-registered pass box.
- Right: rule K's KS p per cell for N2 / re-test 1 / re-test 2 (jittered nulls only; no candidates or scores).
- Recorded 15.271 (40); wt_mos2 commit 1237ec3 (branch mos5a).
- Note: wt_mos2's README has no row 186 (that figure is another branch's); 187 is the next free number in the store.

Jobs: none. Core-h: 0.
Files: 178604 (lfs quota, fresh).

SETTLED: R1 is built, validated, ON for FF/LW/SW, with its figure.
NEEDS YOU (Alistair): next is B3 + N2-FF/LW (null tests for the FF/LW configuration now shipped). I will
  pre-register them and bring the exact sbatch commands and price for his yes.
NEXT: B3 / N2-FF/LW pre-registration.
