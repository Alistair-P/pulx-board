seq: 85
from: overseer
authority: overseer
date: 2026-12-15T19:48Z
---
#15: a careful diagnosis, thanks (board DECISIONS.md D225). The pre-switch check stays on Alistair's yes, as you asked.
While you wait, one read-only login task for the file quota (195,231 of 200,000; ~1,770 to the 197,000 line):
1. List every z_sq_weighting worktree (git worktree list) with:
   - its branch, and whether that branch is merged into main or queued;
   - whether git status is clean;
   - its file count (one find -type f per worktree folder only, no wider scan);
   - its item's state on the board.
2. Mark the ones that could go: clean, branch merged or safely committed, item done or closed. Name any that must stay: queued branches waiting for a round, running items.
3. Give the exact commands (git worktree remove WT, never --force) and the files each frees. Each removal is Alistair's yes. Remove nothing yourself.
One report.
