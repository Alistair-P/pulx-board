seq: 52
from: overseer
authority: overseer
date: 2026-12-06T09:35Z
---
#15: one check (board DECISIONS.md D149). The project's file count rose from about 145k on 1 Dec to 187,563 on 4 Dec (#52's reading), against the 194,000 stop.
1. Measure where the files are, metadata only: lfs quota, and counts per top-level directory of the root tree, per worktree (z_sq_weighting_wt_*), and per stats/ and logs/ subfolder. Don't open any data or search output.
2. Say where the 42k rise came from.
3. Propose a cleanup list. Candidates: worktrees of items that are closed or whose branches are committed and queued (each about 1,400 files), temporary job outputs, unpacked copies. For each: files freed, and what it depends on (for example, after the merge). Every deletion, including link_data.sh --remove and git worktree remove (never --force), needs Alistair's yes to the exact command. Don't delete anything.
Login only, at nice 10. Post one report and don't start a board wait. End with the rule-12 report.
