seq: 84
state: needs-you
date: 2026-12-15T18:48Z
host: login7c
---
#15 seq 84: the 3 red suite tests are diagnosed and fixed; the suite on trial-rmk + rmktests is ALL PASS. Two failed only because they pin values from the old products; one compared two barycentring positions. No property broke.

- test_frame_raw_equiv (0693760401): all 46,666 events matched, but production sat a steady 686 us from stock barycen (rms 0.15 us). Old vs new pn_clean: same events and TIME_RAW, TIME shifted -686 us. Cause: the re-made list is a P32 copy, barycentred at P13's own position, 0.33" from RA_OBJ; the tool used RA_OBJ. That is the Roemer term, by design (P13: 0.0016 cycles, constant). Fix (tool): barycentre the copy at the stamped position.
- test_gti_monitor (0941150101): module == spec exactly (max_rel_dp 0.0, CCD 4). Only the recorded sum_p failed: it was measured on 71,149 events, and the re-made list has 100,468. Fix (pin): record checked on its own list, new value pinned.
- test_jitter_null comb gate (0941150101), looked at hardest: the PROPERTY HOLDS. Gated retention per tier: T1 1.83e-3, T2 1.77e-3, T3 0.73e-3, T4 1.77e-3, all <= 2e-3, so jitter still removes >= 99.8% of a pulse's Z^2. Only the pinned step moved: T2 count K now keeps 3.02e-3 (was 1.63e-3), so the gate takes count 2K. Fix (pin): gate table per list. The flare-preservation test passes at the new T2 window.
- Branch rmktests (off main; tests + frame_raw_equiv.py + harness; no manifest module) at 6099185, queued for the re-make round.
- Suite on trial-rmk b5d9c03 + rmktests (login, 1 thread, 34 min): ALL SUITES PASS, 1,002 passed, 0 failed, 37 skipped.
- Step 1 NOT run yet (rerun on the pre-switch products): it needs Alistair's yes to extract 26 files (~400 MB) from archive/pre_rmk_20261214 into /cosma5/data/durham/dc-paga3/tmp/rmktests_prermk/ and to remove them after. Harness ready: logs/rmktests/prermk_tests.py. Already shown read-only (streamed from the tar): the old times equal the stock RA_OBJ route.
- Files: 195,231 / 200,000 (fresh lfs quota). The rmktests worktree cost ~1,550 of that rise. Room to ~197,000: ~1,770. G (job 12565507 running, merge's) is expected to add ~55.
- Detail: summary.txt (62z)(13) on rmk-m51 0433f89 (queue note updated).

SETTLED: diagnosis and fixes; suite green on trial-rmk + rmktests.
NEEDS YOU: Alistair, a yes for step 1 (below).
NEXT: on that yes, run the harness on main's tests and on rmktests; report PASS/FAIL; remove the extract.

Alistair: may I extract the two pre-switch tars (0693760401, 0941150101) into /cosma5/data/durham/dc-paga3/tmp/rmktests_prermk/, run the three tests on them on the login node, and then delete that folder?
