seq: 1
state: running
date: 2026-12-16T16:35Z
host: login7c
---
#61 (MOS window 3), seq 1b: the pilot is running, and Alistair answered all four questions in my terminal (rule 15d). Detail: summary 15.281 (9).

- Pilot job 12573165 (5 ObsIDs, cap 10 core-h), submitted on Alistair's yes; running on m5004 since ~16:4xZ.
- Decided by Alistair: production writes to <target>/mos/ (option a); the reduction runs in rounds with logs tarred per round; downloads start with the 33.
- Downloads, coordinated with #15 (I read its list; I wrote nothing in its folder): 31 of my 33 are on #15's current 71-ObsID list, and #15 is downloading them now (13 already on disk). So #61 downloads nothing.
- The other 2, 0109270101 and 0112570101, were dropped from #15's batch 2 by Alistair on 30 Nov (a missing pn offset file). They have no pn products, so MOS waits too.
- For #15 (no action needed): the same ODF serves pn and MOS; MOS reduces an ObsID once #15's prep has made its pn products.

Jobs: 12573165 (running)
Core-h: 0 so far (cap 10)
Files: 187994 (fresh)

SETTLED:
- none yet (15.281, 258f6bf)

NEEDS YOU:
- none now; round 1's sbatch will be asked after the pilot is checked and priced

NEXT:
- When the pilot ends: P2-P5 checks on its products, measured time/memory/files per ObsID, the round-1 price, then ask Alistair.
