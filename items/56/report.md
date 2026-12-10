seq: 3
state: running
date: 2026-12-10T17:13Z
host: login7c
---
#56 task 6 DONE: (A) holds per regime as in the totals, but the wind-edge test is NOT feasible with this list (too few soft/supersoft sources).

Alistair chose (a): colours for unmatched rows from the full 4XMM-DR14 by position. Metadata only; DR15/DR14
variability columns not read. No job, 0 core-h. Summary 15.274, commit 2be1c96.

- Regimes (catalogue colours + L, proxy for Sutton 2013; rule fixed before counting): hard UL 59 sources,
  broadened disc 54, soft UL 12, supersoft 2, unknown 24. Colours for 452 / 571 targets.
- A fix before reading results: task 3's CSV stores raw lengths; 15.257's grid-loss factors are applied here and
  the totals reproduce 15.257 exactly (A1 334 ObsIDs / 91 sources, A2 377 / 121).
- (A) per regime, sources passing A1 (total dip <= 300 s): Poisson 46 hard / 10 soft / 32 disc / 1 supersoft;
  at task 4's red-noise factor x7: 11 / 3 / 6 / 0 (all 23); at x40: 3 sources in all.
  A1 and A2 pass at Poisson and x7, fail at x40, as in the totals. Task 7 does the formal rescale.
- Wind-edge test (wind 0.4 vs control 0.1 dip probability per source, Fisher p < 0.05): power 0.63-0.75 at
  Poisson, 0.11-0.31 at x7, ~0 at x40; never the 0.8 needed. The wind group is 10-14 sources against 70-96.
- So (A) can report occurrence per regime, but cannot test the wind-edge picture. A soft/supersoft-selected
  list would be a v2 question (the list was chosen for pulsation sensitivity, favouring bright, hard sources).
- The regime is a colour proxy, not a spectral fit (INFERRED); sources can change class between observations.

SETTLED:
- #56 task 6 (15.274, dad7feb / 1d0e98b / 2be1c96). Item core-h 8.4. Files: 174,050 / 200,000 (fresh).

NEEDS YOU:
- nothing now. Task 7 brings the noise-model and background choices, and the v2 ideas ((B) stacked filter,
  a soft/supersoft list) for docs/TODO.md.

NEXT:
- Task 7: recommendation, A1/A2 rescale, full cost, blinding interface.
