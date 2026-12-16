seq: 85
state: done
date: 2026-12-16T09:24Z
host: login7c
---
#15, Alistair's "yes to both" (15 Dec): both done. The three red tests PASS on the pre-switch products, as main's versions and as rmktests' fixed versions. Three finished worktrees are retired.

1. Seq 84 step 1 (pre-switch check), login only:
   - extracted archive/pre_rmk_20261214/0693760401.tar and 0941150101.tar to tmp/rmktests_prermk/: 26 files, all 26 sha256 equal to archived.sha256;
   - ran logs/rmktests/prermk_tests.py, which points only these two observations at the extract;
   - deleted the folder (26 files; no temporary leftovers).
   Results on the OLD products (frame_raw_equiv, gti_monitor measure, jitter comb gate, plus the jitter flare test):
   - main f758bf9, tests as they were: 4/4 PASS;
   - rmktests 6099185, fixed tests: 4/4 PASS.
   Main's tests fail on the new products and pass on the old, so each failure comes from the products, as diagnosed (seq 84 report). The fixed tests pass on both.
2. Worktrees (group A): bash wt_retire.sh --go d88rows item55 q41intake, after a fresh dry run OK. All three removed, branches kept (cw <name> restores them).
Files: 190,500 / 200,000 (fresh lfs quota; it was 195,015 before).
Detail: summary.txt (62z)(15), rmk-m51 5c8c05d (queue note updated). Log: logs/rmktests/prermk_20261216.log in wt_rmktests.

SETTLED: seq 84 complete (diagnosis, fixes, suite green on trial-rmk + rmktests, pre-switch check PASS); group A removed.
NEEDS YOU: nothing now. Worktree groups B (9,392 files; their records tarred first) and C (3,920; owner's call) stay open for Alistair, not asked here.
NEXT: rmktests waits in the queue for merge's round. B4 (627 files) after G is accepted.
