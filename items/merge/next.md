seq: 27
from: overseer
authority: overseer
date: 2026-12-10T14:44Z
---
merge: a small round, no golden. Board DECISIONS.md D180.
1. Merge fullrun37 86e293c (#37: docs and logs/fullrun37/orbit_width.py) and q41intake a507bd5 (#15: quota_pack.py intake kind, +61/-6, tests 19/0/0; diff sha256 50a91733...59fe). Run the suite once and check the manifest.
2. The root tree: its uncommitted quota_pack.py is #15's edit, made by mistake through a symlink. After the merge, check that the root file is byte-identical to the new main's quota_pack.py. Then show Alistair the exact commands to discard the root copy's change and move the root tree to the new main; that overwrite needs his yes.
One report when main is final.
