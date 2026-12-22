seq: 11
state: needs-you
date: 2026-12-22T17:19Z
host: login7c
---
#37 seq 11 (D245): the a95 rise is D118's S fix, not the regions. Nothing is unexplained above ~5%; the file is ready to adopt.
Jobs: none (login only, from saved records + one S-fix-off load per target). Core-h: 0. Files: 183,369 of 200,000 (lfs quota, fresh).
Worktree wt_a95cut, fullrun37 ab4adf7. Detail: summary 15.265 (15).

1. SPLIT of a95 new/old over the 88 (exact product), median [range]:
   D118 S fix 1.100 [1.000-1.682] | region/data 0.999 [0.913-1.170] | efficiency 0.989 [0.804-1.142]
   threshold 1.000 [0.983-1.016] | k 1.000 [0.989-1.015] | total 1.090. Reference octave identical for all.
   Share of the median log-ratio: D118 +1.11, efficiency -0.13, region -0.01, threshold 0, k 0.
   - D118 (S and background fitted together, default on since 3 Dec) lowers sum p^2; the stored layer predates it.
     With the flag off, 30 of 31 untouched targets give back the old S2 to 1e-4. Untouched: x1.249; re-made: x1.041.
   - Region re-make alone: median 0.985 on the 57, the size of its own validation.
   - Efficiency: scatter 5-6%, below the 9-11% expected for two 12-injection measurements.
   - Largest rise 0824320701, x1.637: D118 x1.548 (same events; sum p 3141 -> 1373).
   - Largest fall 0824320301, x0.833: efficiency x0.804 (re-made, 14.5k -> 18.4k events; ~2.5 sigma of injection noise).
   Note: the 0.25 cut is ~10% stricter under D118 than on 18 Nov; it moved nobody today.
2. X-2's 16 QA: qa_obs.py --one each, login, 0 core-h, ~2-4 min. Writes stats/qa_obs only; the live list can't
   change while live a50.csv lacks X-2. Caveat: the old 86 QA records predate D118 (comb_excess uses N_eff).
3. Adoption: archive a50.csv, a50.json, a50_thresholds.json, stats/a50/red_records; install the new three, #38's 104
   records and the ref104 sensitivity folder; then --list. #13: none of these files is hashed, so no re-hash for
   the install; pointing a50.CURRENT_SENS_DIR at the new folder is an a50.py edit -> re-hash a50.py at the re-stamp.
SETTLED: the rise is explained; no list change.
NEEDS YOU (Alistair): yes to (a) the X-2 QA command, (b) the adoption. Recommend yes to both.
NEXT: on a yes, run it and report; nothing runs meanwhile.
