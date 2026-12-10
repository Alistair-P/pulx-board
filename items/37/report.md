seq: 8
state: done
date: 2026-12-10T13:54Z
host: login7c
---
#37 seq 8 (D179 (e)): I checked how wide the v1 orbit arm searches and what 1.7 Hz costs. It ALREADY searches to 1.7 Hz on all 73 IN targets, so extending it costs nothing.
Jobs: none (login node, ~5 min of pricing, no survey output read).
Core-h: 0.
Files: 173,786 of 200,000 (lfs quota, 10 Dec). fullrun37 86e293c = main 8f41b6e + 1: logs/fullrun37/orbit_width.py, summary.txt 15.265 (10).

1. Ceilings. submit_v1_search.sh passes --orbit-fmax 1.7. The arm searches every octave from 0.01 Hz up to min(1.7, band top): 8 octaves. Band top (frame rule) is 6.8 for 73/73. Ceiling by rule is 1.7 for 73/73, and stays 1.7 for 73/73 after the guard at each list's own --time/--mem. M: 16xM2, 24xM3, 17xM4, 11xM5, 1xM6, 4xM8. T_eff <= 16 ks, so the frozen 16 ks bank covers every octave. Long part (0.2125-0.85 Hz) runs on 18.
   Thresholds: measured and usable for M1-M8 in all 8 octaves to 1.7 Hz. 0.85-1.7 Hz: M2 85.1, M5 106.4, M8 122.5 (200 nulls per cell; 400 at M4-M5; 120-123 at M6-M8). Long part: M4/M5 to 0.85 Hz. NaN cells: 0.
2. Cost at 1.7 Hz, in core-h (guard model / x pilot f_orbit 0.385):
   - 0.85-1.7 Hz: 259.0 / 99.6 (93% of the arm)
   - 0.425-0.85 Hz: 16.2 / 6.2
   - 0.2125-0.425 Hz: 1.4 / 0.5
   - 5 octaves below 0.2125 Hz: 1.7 / 0.7
   - long part: 40.3 / 15.5 (p90 model; never in the pilot)
   - total: 318.7 / 122.5 (115.8-139.4), already inside the 535 search core-h priced on 9 Dec
   - per target: 0.56-5.59 (median 1.35). Longest: 0791010101 3.95, 0883550301 3.53, 0883550101 3.40, 0883550201 3.39 (each 98-99% in 0.425-1.7 Hz); 0791010301 5.59 (long part)
   - no bank build (bank frozen: 1.39M templates, 33 MB at the top octave), no new nulls, no new files; peak 0.06 GB against >= 6 GB per job
   - lowering every ceiling would save ~100 core-h (to 0.85 Hz) or ~106 (to 0.425 Hz)
3. v1 or v2: it is already v1. Frozen, certified code; no module or threshold file changes. When its estimate is over --time, the guard lowers the orbit ceiling one octave at a time (to 0.85, then 0.425, ... then off), before dropping Z3 or narrowing the band, and records it in the JSON. v1_arrays sets --time >= 1.1x the guard's hours, so this never fires in v1.
Caveat for #44: the arm SEARCHES to 1.7 Hz, but the D149 seal REPORTS only open octaves: 58 targets 0.2125-1.7 Hz, 4 targets 0.425-1.7, and 11 (Small Window observations) none until v2. 86.5 of the 107.1 short-bank core-h are in open octaves.

SETTLED
- v1 orbit ceiling is 1.7 Hz on 73/73. No change needed.
NEEDS YOU
- Merge session: fast-forward fullrun37 86e293c (docs and a logs script; no golden). Recommend yes.
NEXT
- #44 Part B lever 5 can use the per-octave table in 15.265 (10). Rebuild seal_v1.json at the tag; 37.3 waits for its triggers.
