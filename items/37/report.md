seq: 7
state: done
date: 2026-12-09T16:15Z
host: login7c
---
#37 seq 7 (D174): built the D149 seal into v1_collect, tested it on synthetic JSONs, queued it. Done.
Jobs: none.  Core-h: 0.  Files: logs/fullrun37/v1_collect.py, data/seal_v1.json, tests/test_fullrun37.py, summary.txt 15.265 (9). Branch fullrun37 b246023 (main 88e7d95 + 2, a fast-forward; includes 7c672f0).
- SEAL FILE data/seal_v1.json, from #52's sealed_window_targets.csv: 53 targets in 32 observations, 45 to 1.7 Hz and 8 to 0.425 Hz; every target to 0.2125 Hz. Same counts as REV. 17 1.4. sha256 26ac03bc...a97a.
- Keyed by obsid, not source: the widened rule is per observation, and each observation has one top. No source-to-section map needed. A target added later to one of the 32 is sealed too.
- Today's 73 IN targets: 58 sealed to 0.2125, 11 to 1.7, 4 to 0.425 Hz. 17 of the 32 observations have no IN target yet.
- --collect now needs --seal. Before any write or print, it drops in memory every sealed octave's threshold, red-noise, usability and orbit-bank rows. It also drops every candidate (refined, follow-up, deep, stacked, orbit, long-part) whose sweep, refined or peak f is at or below top + 10 cells, plus n_cand and red_c (red_c's band, 0.005-0.05 Hz, is inside every seal).
- It then re-derives the verdict and f_min_red from the open octaves. Thresholds are not re-split (D151). JSONs are never rewritten. Outputs: two sealed CSVs (each row has sealed_to_hz and the seal sha256) and a record JSON.
- Why a 10-cell guard: deep rows keep only the refined f, and refinement moves f at most 6.5 cells. The collector refuses if the refine window ever widens past the guard. Cost: an open candidate within 10 cells above a seal (0.25 mHz at 40 ks) is also hidden until v2.
- Sensitivity rows sealed the same way: their usability notes come from the real data's red-noise test, so they could hint at a strong signal.
- Tests: test_fullrun37 14/0/0 (+6), synthetic only. Checks: no sealed f or sealed marker value in the CSVs, the record or stdout; the verdict moves off a winning sealed candidate; input JSONs byte-identical; refusals without a seal or with a bad one. No survey output read.
SETTLED: seal built to D149/D151/D163 and REV. 17 1.4; queued (line updated to b246023).
NEEDS YOU:
- Alistair: two design choices, both on the blind side: the 10-cell guard above each seal, and sealing the sensitivity rows. Recommend keep both.
- Merge session: if round 25 already took 7c672f0, b246023 fast-forwards it. Recommend taking b246023.
NEXT: none for #37 until the tag. At the v1.0 tag, rerun --make-seal on the frozen list (same CSV gives the same sha256). 37.3 waits for its triggers.
