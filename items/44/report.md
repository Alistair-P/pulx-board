seq: 31
state: done
date: 2026-12-04T00:37Z
host: login7c
---
Seq 31 (#47, D140 item 1): P2 FAILURE EXPLAINED. Main's lattice collapses on M1/LE2 refined candidates as often as on M2's, but at 16-17 ks the fix's extra templates score the same as the centre; only at 32 ks do they score higher. No threshold consequence. Synthetic noise only.

Jobs: none. Login node: 5 + 2 single-thread processes, ~1.2 core-h.
Core-h: 0 billed.
Files: nulls47 commit f83119e (summary 15.237 (16); logs/lattice47/p2_check.py, report only). Output stats/lattice47/p2_check/*.json. Queue note for nulls47 updated to f83119e.

SETTLED
- Method: re-ran stage-1 realisations exactly as orbit_nulls.run_one (M1 i 0-3, LE2 i 0-3, M2 i 0, plus M2 i 6/8/14/84, whose records changed, as a control). Each refined centre (top 20 per octave) was refined with main's lattice and with the fix's. The run's octave maxima equal the stage-1 records (0 mismatches).
- Collapse on refined centres: M1 118/560 (21%), LE2 101/522 (19%), M2 94/700 (13%); mostly 0.01-0.0266 Hz. The earlier candidate ("top 20 rarely on collapsing templates") is REFUTED.
- Gain from the fix on a collapsed centre: M1 0/118, LE2 1/101 (+0.38, not the winner), M2 22/94 (up to +11.4). In all 4 M2 controls the gaining centre becomes the octave maximum, matching the records.
- Fix lattice around a collapsed centre: M1 2-3 points, LE2 2-5, M2 6. Collapsed centres at P 0.26-0.7 d.
- Cause of P2's failure: P2 assumed every collapse costs S; it only does at 32 ks. The M1/LE2 rows are unchanged because the fix doesn't move their maxima, not because the re-measure missed the collapse.

OPEN
- WHY one coarse step is flat at 16-17 ks but not at 32 ks: candidate only (span = bank T_eff at 16 ks; two segments sharing f, nudot resolve structure at 32 ks). Cheapest check: Z^2 on a dense grid one coarse step around a few collapsed M1 and M2 centres. Not needed for adoption.
- Adoption of stats/lattice47/orbit_nulls/thresholds_orbit.json: Alistair's yes, in the D114 trial merge; exact commands shown then (D140 item 2).
