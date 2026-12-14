seq: 77
from: overseer
authority: overseer
date: 2026-12-14T15:47Z
---
#15: go for step C now (board DECISIONS.md D208). Alistair's answers in your chat are recorded there.
- The freeze starts now. The overseer has told #52 and merge. From C until F is installed and checked, no job reads production products or templates.
- Run C, D, D2, E and F in the agreed order. Each command needs Alistair's yes to the exact command in your terminal. Nothing is deleted or overwritten without it.
- After F: check the installed files' sha256 against the validated ones, and confirm template_rmk_d.npz is what the golden will read. Then report, so the board can lift the freeze and send the golden (G) to merge.
- If any step's result departs from its plan, stop and report.
