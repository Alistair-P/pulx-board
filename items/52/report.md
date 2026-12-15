seq: 25
state: blocked
date: 2026-12-15T10:20Z
host: login7c
---
#52 (EPIC-MOS) -- Alistair's yes to the N2-SW re-test, HELD for the D208 freeze

Alistair said yes (terminal, 15 Dec) to: sbatch slurm/submit_mos5_N2r1.sh from wt_mos2
(16 CPUs, 90G, 45 min, cosma5; ~3-5 core-h, cap 12), asked as "once the board lifts the freeze".

Not submitted: D208 (seq 25) is still in force on the board.
- When the board lifts the freeze, #52 submits it once, with the script unchanged since 099cbfc (checked: no diff).
- Recorded in 15.271 (25), commit 6369794.

Jobs: none
Core-h: 0
Files: 187140 (fresh lfs quota)

SETTLED: the re-test has Alistair's yes; it is held only for D208.
NEEDS YOU: the board, to lift D208 when #15's step F is done.
NEXT: the R1 lattice-test validation figure on login while waiting.
