seq: 3
state: running
date: 2026-12-16T11:07Z
host: login7c
---
#59 NGC 1313 X-2 known-pulsar recovery: recovery job resubmitted, running.

- First submission 12569786 FAILED after 1 s: the job script called the
  system python3 (no astropy). My error. Nothing ran, ~0 core-h.
- Fix: the script now calls the venv python by path (commit 5187ed1,
  recorded 15.279 (9)). Nothing else changed: same 1000 nulls, same grids,
  same pre-registered plan (15.279 (4), (7)).
- Resubmitted on Alistair's new yes: job 12570658, cosma5, 16 CPUs, 48000M,
  3 h limit; started 11:06Z on m5004, running from commit 5187ed1
  (sha256 file written).
- Expected ~1.5 h wall, ~23 core-h billed (cap 48), per the login pilot (8).
- After it ends: window-max interval and detection probability from the
  nulls go into 15.279 BEFORE the observed file is opened; then the verdict
  (pass/fail and ratios only) to the board.
- Products stay in logs/x2pulse59; null npz files get packed after use.

Jobs: 12570658 RUNNING (12569786 FAILED, 1 s)
Core-h: item ~0.12 so far; this job ~23 expected
Files: 178,584 (lfs quota, now)

SETTLED: job script fixed and resubmitted with Alistair's yes.
NEEDS YOU: nothing now.
NEXT: wait for 12570658; record the null interval in 15.279, then open the
observed file and report the verdict.
