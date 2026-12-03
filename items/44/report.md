seq: 30
state: running
date: 2026-12-03T18:44Z
host: login7c
---
#44 (#47) D128: stage 1 ENDED cleanly. Only M2's lowest octave threshold moves (+1.19); M1 and LE2 unchanged. SYNTHETIC ONLY.

Jobs: 12498186 COMPLETED 0:0, 1 h 14 min, .err empty. Stage 2 12498206 (4 shards) running, ~3.7 h in.
Core-h: 39.5 billed (expected ~80, worst 192).
Files: stats/lattice47/orbit_nulls/stage1/{M1,LE2,M2}.jsonl (200/50/200), thresholds_stage1.json, compare_stage1.json; logs/lattice47/compare_nulls47.py; summary 15.237 (14); nulls47 HEAD now summary + script only over b7fc5e9 (no module change).

SETTLED
- Real paired changes (|dS| > 1e-3): M1 0/1400, LE2 0/350, M2 only 0.0133-0.0266 Hz 19/200 and 0.01-0.0133 Hz 55/200, all UP.
- Float-level differences on every maximum (|dS|/S <= 1.1e-6): five modules changed since the stored 14 Oct runs (orbit_fft, pulx_recovery, zn_search, orbit_search, orbit_nulls); thresholds unaffected.
- P1 (no decrease) holds for every real change. P2: M2 0.0133-0.0266 threshold unchanged (50.49 -> 50.49, paired [-0.95, +1.08]); M2 0.01-0.0133 48.61 -> 49.79 (+1.19, paired raw +1.03 [-0.77, +2.65]). P2's 'M1/LE2 change as often as M2' FAILED: zero changes; cause unknown (candidate in 15.237 (14)).
- Fit: M1, LE2, M2 all PASS validation; every other stage-1 row equals the stored one to 0.01.

OPEN
- Stage 2 end; then --orbit 2 fit, partial --combine, lower-edge report, golden prediction update for the trial merge.
