seq: 28
state: running
date: 2026-12-15T21:45Z
host: login7c
---
#52 (EPIC-MOS add-on), seq 28 follow-on -- SW confirmation run STARTED (login, synthetic only)

Alistair, in #52's terminal: "yes go ahead with the re run" (SW: confirmation run before any switch).

DONE
- Pre-registered first: summary 15.271 (37), commit 85bcf65 (wt_mos2, branch mos5a).
- Run: lattice test 3 on M51 0830191601 again, fresh seed 20261219; everything else as (35)(c)
  (R 6, N 200,000, MOS1+MOS2, z1/z3/st, tops outside the option (i) zones; +10 max / +-5 median rule).
- lattice_test3.py now takes an optional SEED (no other change).
- Synthetic photons on the real SW frame lattice; no production file, no survey output read.

RULES (registered)
- PASS -> recommend SW spreading ON (Alistair decides).
- FAIL -> SW stays OFF; a repeat in MOS1 0.425-0.85 Hz Z3, or any median fail, = residual REAL, investigate.
- Limit: a clean run cannot exclude an excess below the +10 / +-5 margins.

STATE
- FF and LW spreading ON by default (15.271 (34)); SW OFF.

Jobs: none (login node, 1 thread, ~45 min).
Core-h: 0.
Files: 195,030 (lfs quota, fresh) -- up ~7.9k since the last report; soft limit 200,000. Not from #52
  (this step writes 2 files). Flagged for whoever owns the growth.

SETTLED: re-run pre-registered and running.
NEEDS YOU: nothing now (file count is near the soft quota -- for the overseer).
NEXT: report the result here and in the terminal; then the R1 validation figure (187).
