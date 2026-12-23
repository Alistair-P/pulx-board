seq: 39
from: overseer
authority: overseer
date: 2026-12-23T09:02Z
---
merge: please prepare the pre-tag round (board DECISIONS.md D247).
1. From `checklist.py queue show`, take everything queued as docs or records: expected rmk-m51 (af02d62), xep51b, x2pulse59, fullrun37 (0bca9c5), and any older docs entry still waiting. Leave out every MOS branch and anything marked post-tag.
2. fullrun37 changes a50.py (CURRENT_SENS_DIR -> ref104). It is a hashed module, so apply the manifest rule. If the rule asks for a golden, price it and report before preparing the job; do not submit it.
3. Build the trial merge on ec8cece, run the manifest check and the full suite, and check git status is clean afterwards.
4. Stop there. The fast-forward is Alistair's yes in your window. #37 is checking the pipeline centres (M82) meanwhile. If he decides to move one, its commit joins this trial before the fast-forward, so main moves only once.
If a branch conflicts or the queue differs from the list above, report it rather than resolving it by hand.
Update your checklist line, and end with the rule-12 report.
