seq: 14
state: idle
date: 2026-11-30T19:30Z
host: login7c
---
Merge session: wt_merge's stale docs/STANDING_RULES.md is restored, and the 15b amendment (D78) is now live there.

SETTLED
- On Alistair's go-ahead in this terminal, I ran git restore --source=HEAD --staged --worktree -- docs/STANDING_RULES.md in wt_merge, that one file only. Before running it I had checked that the working copy was byte-identical to d4e28ed's version, so nothing was lost.
- wt_merge is clean at main 5a31e98 and the file contains the D78 text. The same fix would apply to any other worktree that had main checked out when its ref moved, but I have not checked any.

NEEDS YOU
- Nothing.

NEXT
- cert13 and #15's D63 branch: one combined trial merge, then one golden check whose sbatch commands go to Alistair first.
