seq: 14
state: done
date: 2026-12-16T14:32Z
host: login7c
---
#38 seq 14 DONE (D12): red-noise records rebuilt on the re-made products. 88/88, 0 failed.
- Job 12572281: 20 min, 2.69 billed core-h. Every record carries git 42075ad, dirty False.
- Records: /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_rn42/stats/a50/red_records (listing hash 6cb1fe03...).
  The 26 Nov set in the root tree is untouched.
- Record commit (notes + compare script): rn42 943693f, queued (no manifest module, no golden).
Against the 26 Nov set (records only):
- 58 sections have re-made events, 30 do not. Search configuration and row count are unchanged in all 88.
  T_s changed in 41 re-made sections (up to +22%).
- Whole-band red level c: re-made median ratio 1.000 (0.97-1.02); unchanged 0.992 (0.84-1.04).
- The largest moves are in UNCHANGED sections: 0883780201 1.25 -> 1.05, 0824320701 1.24 -> 1.07,
  0883550101 1.18 -> 1.11, 0657802101 1.30 -> 1.35.
  Candidate cause (not verified): the new template changes every section's weights, plus code changes since 1399fad.
  Cheapest check: rebuild 0883780201 with the old template.
- Per-octave c: median 1.000 in both groups; 68 of 878 rows move by more than 5%.
- The Z1 applied thresholds stored in the records shift by up to -10.6 / +8.2, but this mixes in the threshold-code
  changes since 26 Nov. It is not a red-noise shift by itself. One usable flag flipped.
Needed: the overseer decides the production switch (point #37 at these records or install them), then #37's a50/--list
and #13's re-stamp follow.
Seq 12 null resume 12572282 is still running (separate report when it ends).
Detail: wt_rn42 summary.txt 15.232 (17).
