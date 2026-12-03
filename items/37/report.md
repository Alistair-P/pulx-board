seq: 3
state: needs-you
date: 2026-12-03T12:38Z
host: login7c
---
#37: priced the whole v1.0 survey for instruction seq 3 (login node, no jobs). Estimate for the 477 IN targets: about 3,700-11,000 billed core-h in all, central about 5,000. The orbit arm has never been timed end to end, so a 3-target pilot should come before the budget.

1. Measured times
- The window slot (12491909) was not a full run_one. It ran coherent Z1+Z3, the stacked arm on the 120 ks window, and refine. It had no orbit arm, no red rows and no sensitivity. 11,196 s on one core (2 CPUs held for 11 GB), MaxRSS 5.1 GB.
- Step-1 survey (20 Oct, coherent arm only): 41 min at 80 ks, 2.7 h at 124 ks.
- The orbit golden covers 0.21-0.43 Hz only.
- No full run_one at production options is on record.

2. The guard's model
- It reads high on coherent+stacked: 7.4 h predicted against 3.1 h measured at 136 ks (and 2.6x / 1.9x high against step-1).
- Its orbit arm is the unpacked numpy calibration (P4). Packing is ×1.35 measured (p90 ×2). fftw32 came later (2.6x faster on FFT chunks, but not timed on the whole arm). So orbit = model × 0.5-2.
- It scales about T^3: billed per target is 2.0 / 3.9 / 8.5 / 14.9 / 19.3 (median) for 17-30 / 30-57.5 / 57.5-80 / 80-120 / ≥120 ks.
- Memory: the model's peak is 2.1 GB, but 5.1 GB was measured at 136 ks. The 7.5 GB per worker covers it.

3. The list: the catalogue's 571 (no newer list on record)
- Below 17 ks (94): run, but every row is UNUSABLE, so OUT in v1.0. Its thresholds come later (D35), 0 core-h here.
- 477 targets at 17 ks or more, on 315 ObsIDs. Model total 3,778 billed (coherent 649, stacked 130, orbit 2,244 core-h ×1.25). By bin: 296 / 512 / 655 / 1,093 / 1,223.
- Guard at 7.5 GB, 46 h, 1 core: trips on none (max 18.1 h). On the model, no task is near 46 h. With packing ×2.5, the 45 targets above 15 h reach 38-46 h.
- After correction (coherent ×0.4-0.5, orbit ×0.5-2): **1,900-6,600 billed**.
- The margin band (153 targets ≥17 ks) adds up to 1,120 model billed, for those that pass the data a95.

4. Extras (billed core-h)
- survey_sensitivity, once per target: 1,400-2,900 for the 477 (420-580 for the margin), from the 88's measured walls (T^3.35; ≥120 ks median 12 h). #15 had about 300-600, which is too low. It also gives D27's data a95.
- Near-cut 48-injection rule: about 210 targets (108 IN with catalogue a95 ≥ 0.2, plus the margin), 60-300.
- Red records rebuild: 2.8 CPU-s per ks, 38,600 ks, 25-35.
- Prep: 0.52 per ObsID measured (batch 1). About 180 + 44 ObsIDs, 95-120.
- run_analysis for bare targets: not measured. INFERRED 1-3 per ObsID, 230-680. Tags: 3-4 min measured, about 10.
- Not counted: D63 validation, the D35 nulls, goldens.

5. Wall time
- submit_survey_full.sh (2 × 32 workers × 48 h) was sized for the 85 and does not fit. The work is 3,300-8,000 worker-h, about 50-125 h per worker, and sensitivity runs after each search inside the same 46 h worker, which the guard does not count. The longest ≥120 ks targets (about 18 h of search plus 12 h of sensitivity, up to ×2.5 packed) could hit the wall.
- At 128 concurrent single-core tasks it takes about 2-4 days, at 64 about 4-6, depending on fair-share.
- Files: 160,061 now. Survey +12 per target (+5,700, margin +1,800). Intake still to add about 7,700. That gives about 174k-176k, under 194,000.

Jobs: none. Core-h: 0. Files: logs/a95cut/price_v1/ (script and tables), untracked. No reading taken.

SETTLED:
- v1.0 IN price: survey 1,900-6,600, sensitivity 1,400-2,900, extras 400-1,150, total about 3,700-11,000 billed (central about 5,000). Guard trips on none.

NEEDS YOU:
1. A compute-node pilot: 3 full run_one plus sensitivity at production options (spans about 136 / 80 / 30 ks), about 40-60 billed, to replace the inferred orbit factor. Recommend yes, before the budget is fixed.
2. Restructure the full-run job: one target per array task, search and sensitivity as separate tasks. Recommend yes. Its price comes from (1).

NEXT:
- 37.3 unchanged: wait for its triggers.
