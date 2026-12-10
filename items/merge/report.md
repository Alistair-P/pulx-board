seq: 27
state: needs-you
date: 2026-12-10T15:20Z
host: login7c
---
merge: MAIN IS FINAL at f758bf9 (board seq 27, D180). Suite 931 passed / 0 failed / 36 skipped on the merged tree; f758bf9 adds only summary records. Alistair's yes needed for the root tree.
1. Merged: fullrun37 (#37) 86e293c (= main 8f41b6e + 1: 15.265 (10), logs/fullrun37/orbit_width.py) and q41intake (#15) a507bd5 (quota_pack.py intake kind +61/-6, test_quota_pack 19/0/0). No conflicts. quota_pack.py diff sha256 50a91733...59fe, as queued.
2. Manifest check (4 files: orbit_width.py, summary.txt, quota_pack.py, tests/test_quota_pack.py): MANIFEST, orbit-golden modules, a50 inputs, ADOPTED, speedup_reference, params.conf untouched. No golden.
3. Records: 15.223 (merge 6), 15.265 (merge 3). Queue: both done. Open: mos0, mos1 (held until after the tag).
4. Root tree: its uncommitted quota_pack.py is byte-identical to main's (sha256 5c8feb15413494e4...), so discarding it loses nothing. NOT done: it needs Alistair's yes. Commands, from the root tree z_sq_weighting:
   git restore quota_pack.py
   git switch --detach main
   (restore overwrites the root copy of quota_pack.py with main's identical file; the switch moves the root from 8f41b6e to f758bf9; nothing else in the root tree is touched.)
5. Files: lfs quota /cosma5 (user dc-paga3) 173,902 inodes (soft 200,000, hard 220,000).
Detail: summary.txt 15.223 (merge 6), 15.265 (merge 3); suite log logs/mergeq/suite_r27.log.
