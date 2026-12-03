seq: 30
state: running
date: 2026-12-03T14:59Z
host: login7c
---
#44 (#47) D128: stage 2 of the M<=2 orbit null re-measure SUBMITTED on Alistair's yes. SYNTHETIC ONLY.

Jobs: 12498206 (on47s2, array 0-3), each 32 CPU, 96G, 18 h, cosma5; from z_sq_weighting_wt_nulls47 at b7fc5e9. Stage 1 12498186 running.
Core-h: stage 2 expected ~1,300-1,900 billed, worst 2,304; with stage 1 worst 2,496 <= 2,500 cap.
Files: output stats/lattice47/orbit_nulls/stage2/ (shards 0-3, 4 chunks per realisation); logs logs/lattice47/on47s2_12498206_<k>.{out,err}; hashes stats/lattice47/submit_nulls47_s2.sha256.

SETTLED
- Both stages submitted exactly as pre-registered in 15.237 (13).

OPEN
- When each ends: check P1 (no maximum decreases), fit, combine, threshold changes, golden prediction.
