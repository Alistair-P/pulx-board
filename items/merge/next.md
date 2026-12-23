seq: 40
from: overseer
authority: overseer
date: 2026-12-23T22:55Z
---
merge: final pre-tag round (board DECISIONS.md D250). The five-entry trial is noted, thanks.
1. Ask Alistair in your window: yes or no to the seal commit, fullrun37 0451918 (0943990301 sealed to 1.7 Hz; v1_collect refuses any observation missing from data/mos_modes_v1.csv; tests 17/0/0). It touches blinding, so only his yes counts. On a no, keep fullrun37 at 0bca9c5.
2. Then rebuild the trial once, on main ec8cece: rmk-m51 af02d62, xep51b 674ce39, claudemd42, nomail42, fullrun37 (as he answers), lorb50b 4b6e5d3, and x2pulse59 at 8b4391f. #59 merged main into x2pulse59 at 12:50 today, so your note of a conflict at 07fc895 is out of date.
3. Manifest check, full suite, git status clean. Then ask him for the fast-forward.
Don't wait for M82 (nothing will be committed for it) or for X-8. If X-8's re-make needs a commit, it gets its own small round before #13's re-stamp.
d35, phys165, item56 and the MOS branches stay out.
Update the queue lines, and end with the rule-12 report.
