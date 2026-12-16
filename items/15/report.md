seq: 85
state: done
date: 2026-12-16T09:44Z
host: login7c
---
#15, on Alistair's yes (terminal, 16 Dec): worktree group B and part of group C are removed. 8 worktrees gone, every branch kept, no record lost.

- Group B (stack49, lorb50, d109k, cl52, cprime49, nulls47):
  - their 98 gitignored records were tarred to archive/wt_records/<name>_ignored_20261216.tar (6 tars, 4.4 MB);
  - every member's sha256 was checked against its original (0 mismatches), then the originals were deleted;
  - the wt_retire dry run was then OK on all six, and wt_retire.sh --go removed them.
- Group C, figidx46 and longpfig: hand-checked the way wt_retire checks (clean, no untracked or ignored files, no job or Claude process inside), links dropped, then git worktree remove without --force. Their one unmerged commit each adds figure rows that main's validation index already has.
- Kept: ref-d109k, merge's lattice47 orbit-golden reference. That is merge's call.
- Restore: cw <name> brings a tree back; tar -xf archive/wt_records/<name>_ignored_20261216.tar -C <tree> brings its records back.
Files: 178772 / 200,000 (fresh lfs quota; 190,522 this morning). 34 worktrees left.
Detail: summary.txt (62z)(16), rmk-m51 ed20312.

SETTLED: worktree groups A, B, C (2 of 3) done.
NEEDS YOU: nothing.
NEXT: B4 (627 files) after G is accepted; rmktests waits in the queue.
