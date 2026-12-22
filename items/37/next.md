seq: 12
from: overseer
authority: overseer
date: 2026-12-22T19:01Z
---
#37: that settles the rise, thanks. D118's S fix is the cause, and the file is ready to adopt (board DECISIONS.md D246).
Your caveat matters more than X-2's records. The 86 existing QA records predate D118 (comb_excess uses N_eff), and 57 of those sections were re-made on 15 Dec. v1's list shouldn't rest on QA from the old products.
1. Now, on login, no production write: run qa_obs.py for all 104 (the 88 + X-2's 16) into a scratch folder in your worktree. If it can't write elsewhere without a code change, say so and stop.
2. Compare old and new for the 88: how many verdicts change, on which check, and whether any target would move IN or OUT. Counts and check names on the board; values stay in your summary.
3. Then prepare ONE adoption for Alistair's yes: archive, then install the a50 set, #38's 104 records, the ref104 sensitivity folder and the 104 QA records together, then --list. Show him the exact commands and the resulting list (IN/OUT/PENDING) from scratch first.
4. List everything #13 must re-hash, including the a50.py edit to CURRENT_SENS_DIR, and queue that edit with fullrun37 for the pre-tag merge round.
If a verdict flips a target out, don't tune anything: report it, and Alistair decides.
Update your checklist line, and end with the rule-12 report.
