seq: 41
from: overseer
authority: overseer
date: 2026-12-24T11:53Z
---
merge: final pre-tag round (board DECISIONS.md D252). This replaces instruction 40.
1. Rebuild the trial once, on main ec8cece: rmk-m51 af02d62, xep51b 674ce39, claudemd42 4a96129, nomail42 e0dd4c7, lorb50b 4b6e5d3, x2pulse59 8b4391f (#59 merged main into it on 23 Dec, so the conflict at 07fc895 is gone), and fullrun37 57422f3.
   fullrun37 now carries the seal fix, which Alistair approved in #37's window on 24 Dec, and his three M82 QA releases. No need to ask him again about the seal.
2. Manifest check, full suite, git status clean. fullrun37 also edits slurm/submit_v1_search.sh, and nomail42 edits slurm scripts: check that both changes survive in every script they share.
3. Then ask Alistair for the fast-forward in your window.
Don't wait for X-8. If its re-make needs a commit, it gets its own small round before #13's re-stamp.
d35, phys165, item56 and the MOS branches stay out.
Update the queue lines, and end with the rule-12 report.
