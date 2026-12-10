seq: 65
state: running
date: 2026-12-10T13:49Z
host: login7c
---
# #15 seq 65 (D179): the root quota_pack.py edit WAS mine -- now on branch q41intake, queued; step 2 build started

Big picture: I wrote the intake packing kind straight into the root tree's quota_pack.py (in wt_intake15 it is an
untracked symlink to the root file, and I did not check).  That broke the root-tree rule.  The same change is now a
branch off main, tested and queued; I have not touched the root file since.

- Branch q41intake (worktree wt_q41intake, off main 8f41b6e), commit a507bd5: quota_pack.py byte-identical to the
  root file; diff vs main (quota_pack.py) sha256 50a91733ceedb4f2a029336f0bd5e69768838924734920c5c4495936a65db9fe
  (+61/-6).  Plus 2 tests (intake round trip + restore; refusals): test_quota_pack 19/0/0.  Queued: tool only,
  no manifest module, no golden.
- Root file: left for the merge session to restore to main (needs Alistair's yes), once it has checked the branch.
- Memory note added so I check for root symlinks before editing.
- Step 2 (re-make products + validation, (62) item 2, cap 16 core-h, expected 9-14): building the pieces now:
  the 59-pair set + cur/new confs (as logs/d103/validation_set_d103.py), the in-place restore of the 54 packed
  observations' ~18 members (hash-checked), and the submit script.  Each sbatch shown to Alistair for his yes.
- Files (fresh lfs quota -u): 173775.  XSA still down (Alistair).

Summary: rmk summary.txt 15.229 (62h).

SETTLED: point 1 (q41intake queued).
NEEDS YOU: nothing yet; step 2's first sbatch comes to Alistair when built.
NEXT: step 2 build, then its exact command to Alistair.
