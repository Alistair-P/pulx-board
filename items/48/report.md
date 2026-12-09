seq: 4
state: needs-you
date: 2026-12-09T12:41Z
host: login7c
---
#48 step 2d: the orbit cells now follow the survey's dense helium-star bank (Alistair, terminal, 9 Dec: "yes make the change"). No job ran; no real photons read. Summary 15.249 (11); commit fbc68aa (wt_compl48, compl48).

1. Alistair asked whether the grid covers the dense He stars the search is built for, and whether it matches the orbits the survey searches.
   - The short bank is 0.05-0.7 d with a sin i up to a Roche-filling He donor (R = 0.2 Rsun M^0.6, cap 10 Msun): 1.87 lt-s at 0.05 d (4.7 Msun), 4.69 / 8.05 / 14.17 lt-s at 0.12 / 0.27 / 0.63 d (10 Msun).
   - Correction: my earlier terminal answer called 5/15 Msun short orbits unphysical using an H main-sequence radius. For He donors they fit.
   - The step-2c 15 Msun cells (i = 60 deg) were just OUTSIDE the bank at every short period (above the 10 Msun cap).
2. New cells (DESIGN):
   - P <= 0.63 d: 1 Msun (small donor), 5 Msun, and the bank's own limit (a sin i = a_max_ls(P)).
   - 1.5 and 3.4 d: 5 and 15 Msun (no short-bank template; searched by 16 ks segments + nudot).
   - 16 cells, was 12. Spot check 0.85-1.7 Hz keeps 6 cells (0.12 / 0.63 d: 5 Msun + edge; 3.4 d: 5 / 15 Msun).
3. Code: compl_maps.py HE_EDGE + cell_asini (refuses the edge outside 0.05-0.7 d). 19 synthetic tests pass (1 new).
4. Price: orbit 0.2125-0.425 Hz ~64, 0.425-0.85 Hz ~692 compute core-h; total ~5,020 compute, billed ~6,300-8,200; >= ~120 workers.
5. No new nulls: draws are judged against the existing measured orbit thresholds.

Jobs: none. Core-h: 0 this step, 0 since the item began.

SETTLED:
- #48 (line #54) orbit cells on the He-donor bank; 15.249 (11), fbc68aa.

NEEDS YOU:
1. Checklist line #54 = board 48. For the overseer.

NEXT:
- After the v1.0 tag: a priced compute-node pilot, submitted only on Alistair's yes to the exact command.
