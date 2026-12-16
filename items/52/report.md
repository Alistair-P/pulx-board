seq: 28
state: needs-you
date: 2026-12-16T10:00Z
host: login7c
---
#52 (EPIC-MOS add-on), seq 28 follow-on -- SW confirmation run: PASS (synthetic, login)

RESULT (summary 15.271 (38), wt_mos2 commit on mos5a)
- M51 0830191601, fresh seed 20261219, rules as pre-registered in (37): 48 cells, 0 fail.
- Spread - control medians -2.0..+3.3; largest max gap +5.5 (limit +10).
- The cell that failed in (36) (MOS1 0.425-0.85 Hz Z3): clean (max 49.5 vs 48.3; medians 43.0 vs 42.9).
- The fail in (36) did not repeat: read as chance, like FF's earlier one.
- Limit (registered): cannot exclude an excess below the +10 / +-5 margins.
- First launch (15 Dec) was killed with its session before writing anything; restarted unchanged.

STATE
- FF and LW spreading ON by default; SW still OFF until Alistair decides.

Jobs: none (login, 1 thread, 42 min).
Core-h: 0.
Files: 178308 (lfs quota, fresh); soft limit 200,000 -- for the overseer, not from #52.

SETTLED: SW confirmation PASS.
NEEDS YOU (Alistair): switch SW spreading ON by default (recommended)?
NEXT: on his yes, the one-line table change + tests; then the R1 validation figure (187).
