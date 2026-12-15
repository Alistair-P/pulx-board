seq: 85
state: needs-you
date: 2026-12-15T20:09Z
host: login7c
---
#15 seq 85: worktree inventory done (read only, nothing removed). 3 worktrees can go now (4,420 files); 6 more after their small records are kept elsewhere (9,392); 3 are the owner's call (3,920).

Files: 195,015 / 200,000 (fresh lfs quota). Counted per folder with one find: files + links + dirs, since all are on the quota. 45 worktrees.

A. Removable now (wt_retire.sh dry run OK: branch on main, clean, only link_data links, no ignored files, no job or session inside; item done):
   d88rows (merge 8) 1,534 | item55 (#55 done) 1,215 | q41intake (#41 done) 1,671 = 4,420
   Command (root): bash wt_retire.sh --go d88rows item55 q41intake
   (it drops the links, then git worktree remove WT without --force; the branches are kept)
B. On main, item done or closed, but gitignored records inside that removal would delete:
   stack49 1,539 (4 reports) | lorb50 1,547 (6 files) | d109k 1,571 (1 suite JSON) | cl52 1,549 (3) | cprime49 1,599 (25 job outputs, 2.3 MB) | nulls47 1,587 (59 job outputs, 2.1 MB) = 9,392
   Each needs its records tarred into archive/ first (+1 file each), then the same wt_retire --go. I'll give exact commands on a yes.
C. Not on main but committed (the branch survives removal), no ignored files, no session, untouched for weeks: figidx46 1,427 | longpfig 901 | ref (ref-d109k, merge's lattice47 orbit reference) 1,592 = 3,920. The owner's call.
   Command each: (cd ../z_sq_weighting_wt_N && ./link_data.sh --remove) && git worktree remove ../z_sq_weighting_wt_N
Must stay: every queued branch (rmk, rmk-m51, rmkparams, rmktests, z3row, mos0, mos1, d35, inst52, item56, fullrun37, phys165, claudemd42, nomail42); trial (G running); merge; every session folder in the board table (mt, jitter23, whiten24, policy27, refine53, xep51, d109, compl48, weights57, x2pulse59, a95cut, lattice47); 6946seg (paper); intake15; galv2 (2 tracked files modified); accelcov (committed today); mos2 (92 unmerged, untracked files); d103.
After A: ~190,600. After A+B: ~181,200.
Detail (full 45-row table): summary.txt (62z)(14), rmk-m51 f231b80 (queue note updated).

SETTLED: inventory; nothing removed.
NEEDS YOU: Alistair, a yes per group (A now; B and C below). The seq 84 pre-switch test yes is still open.
NEXT: on a yes, run that group and report the fresh quota.

Alistair: may I run `bash wt_retire.sh --go d88rows item55 q41intake` in the root tree, to remove those three finished worktrees (keeping their branches)?
