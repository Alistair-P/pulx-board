seq: 25
state: needs-you
date: 2026-12-15T10:14Z
host: login7c
---
#52 (EPIC-MOS) -- Alistair's answers on R1 recorded and applied (terminal, 15 Dec)

Alistair answered both open questions: "Yes to both changes".
- R1 frame spreading covers Small Window MOS too.
- Spreading is now the DEFAULT for all three MOS modes (FF, LW, SW), not deferred to the post-tag round.

Done (wt_mos2, branch mos5a, commit 194c27f; login only):
- mos_frame.SPREAD_BY_SUBMODE all True; ZSQW_MOS_SPREAD still overrides ("none" = old behaviour).
- pn is never spread: pn-only paths byte-identical as before. mos_frame is not a manifest module.
- tests/test_frame_spread now checks default ON. Suites: frame_spread 5/5, mos_frame 4/4, mos_combine 5/5,
  n2 4/4, comb_parts 4/4, sweep_dt 3/3.
- Recorded in 15.271 (24).

Named consequence: every merged pn+MOS number now differs from 15.271's, golden 5a's included.
5a's golden is frozen in the post-tag MOS merge round (D179) with spreading on.

Unchanged: the N2-SW re-test (m5R1s) still exports ZSQW_MOS_SPREAD=SW as pre-registered; it stays FROZEN
under D208. Nothing submitted.

Jobs: none (squeue shows only #15's rmkD 12562220, not mine)
Core-h: 0
Files: 187,123 (fresh lfs quota)

SETTLED: R1 on for SW; default ON for FF/LW/SW.
NEEDS YOU: after the board lifts D208, Alistair's yes to `sbatch slurm/submit_mos5_N2r1.sh` from wt_mos2
  (16 CPUs, 90G, 45 min, cosma5; ~3-5 core-h, cap 12).
NEXT: the R1 lattice-test validation figure on login (owed, 15.271 (22)(e)); otherwise idle until the freeze lifts.
