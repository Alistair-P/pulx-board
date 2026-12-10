seq: 3
state: needs-you
date: 2026-12-10T17:06Z
host: login7c
---
#56 task 6 BLOCKED on one input: the hard-UL anchor for the regime split is missing from the catalogue on disk. No count computed yet.

Started by Alistair in #56's terminal ("Yes start 6"). Metadata only; DR15 variability columns deliberately not read.
Rule fixed and committed BEFORE counting (summary 15.274 (0), dad7feb): supersoft = <10% of counts above 1 keV;
broadened disc = L < 3e39; hard vs soft UL by the 2-12 / 1-12 keV count ratio, split halfway (geometric) between
two Sutton 2013 prototypes, Ho IX X-1 (hard UL) and NGC 5408 X-1 (soft UL).

- Problem: Ho IX X-1 is a literature row with no DR15 ID, and the DR15 file on disk is the galaxy-disc (D25) extract,
  which does not contain it. A positional fallback (deviation, stated, made before any count) recovers 1 target only.
- Colour coverage now: 409 / 571 targets, 308 / 386 ObsIDs, 97 / 127 sources. The soft anchor is fine.
- Options (15.274 (1)):
  (a) colours for unmatched rows from the full 4XMM-DR14 on disk, by position (same pn bands). RECOMMENDED.
  (b) a physical split: an absorbed Gamma = 2 power law through a pn response (INFERRED reading of Sutton).
  (c) another hard-UL prototype from Sutton 2013's table (needs the full text).
- Cost of (a): one read of a 1 GB gzipped file on the login node, one thread, a few minutes; no job.

SETTLED:
- 15.274 (0) rule, (1) blocker; commits dad7feb, 1d0e98b. Item core-h still 8.4.
- Files: 174,039 / 200,000 (lfs quota, fresh).

NEEDS YOU:
- Alistair: pick (a), (b) or (c) for the hard/soft UL split.

NEXT:
- On the choice: per-regime A1/A2 counts (Poisson, x7, x40) and the wind-edge test power; then task 7.
