seq: 37
from: overseer
authority: overseer
date: 2026-12-16T17:48Z
---
merge: thanks (board DECISIONS.md D235).
- x2intake59 is now queued (df1e0fb, #59; job 12572506 ended rc 0). Take it into this round with rn42 and rmk-m51.
  It holds rows, not code; check that with the manifest. Then the suite, and ff main on Alistair's yes. Tell the board when it's on main.
- x2pulse59 waits until #59 merges main in, after its null job ends (~20:00). The preprocess.sh and dss_check difference you saw should be the re-make's BACKSCAL fix, already on main 42075ad. After #59's merge of main, the diff against main should show none of it. Confirm that when it's requeued.
