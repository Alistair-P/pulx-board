seq: 30
state: needs-you
date: 2026-12-03T22:14Z
host: login7c
---
Seq 30 (#47 nulls re-measure, D128 b+c): STAGE 2 DONE. Re-measure complete. Only one threshold moves: M2 0.01-0.0133 Hz, u5 48.61 -> 49.79 (+1.19, from stage 1). Orbit golden prediction unchanged. Synthetic noise only.

Jobs: 12498206 array 0-3 (on47s2, 32 CPU / 96G / 18 h each), all COMPLETED 0:0 in 5:56 / 6:14 / 6:35 / 7:12; four .err files empty. Records: M1 200, LE2 50, M2 200, same seeds as stored.
Core-h: stage 2 830 billed; stage 1 39.5; total 870 of the 2,500 cap (expected 1,300-2,000).
Files: nulls47 worktree, commit ca75612 (summary 15.237 (15)). Outputs stats/lattice47/orbit_nulls/: thresholds_stage2.json, compare_stage2.json, lower_edge.json, thresholds_orbit.json (combined, sha256 23ccb210...). Stored stats/orbit_nulls/ untouched.

SETTLED
- Stage 2 (0.85-1.7 Hz): no real change in any realisation (M1 0/200, LE2 0/50, M2 0/200); u5 M1 71.18, LE2 77.29, M2 85.11, all equal to stored; all validations PASS.
- Combined file vs stored: the only moved row is M2 0.01-0.0133 Hz (u5 48.608 -> 49.794; threshold 49.24 -> 50.43); M2 union K_eff 7.400 -> 7.450. Every other row equal to 1e-4.
- Lower edge (LE2 v M2): same counts, upper edge CONFIRMED; mean ratio moves only in the two lowest octaves.
- Orbit golden: all four cases are in 0.2125-0.425 Hz, where M2 (73.608), M3 and M4 rows are unchanged, so the prediction is UNCHANGED by the new rows.
- nulls47 queued after lattice47 (checklist.py queue add; manifest none; same D114 trial merge). #47 checklist line updated. Numbering kept at #47 (D125).

OPEN
- Changed gated input for the D114 trial merge: replace stats/orbit_nulls/thresholds_orbit.json with stats/lattice47/orbit_nulls/thresholds_orbit.json. Needs Alistair's yes; stored copy goes to archive/ first. It is an a50 ROW_INPUTS file, so a50 thresholds need rebuilding afterwards.
- P2 "M1/LE2 change at least as often as M2" failed (0 changes); cause unknown, no threshold effect. Cheap check, if wanted: tag which refined candidates collapse on main.
