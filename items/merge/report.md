seq: 26
state: done
date: 2026-12-10T13:11Z
host: login7c
---
merge: MAIN IS FINAL at 8f41b6e (board seq 26, D177). Suite 929 passed / 0 failed / 36 skipped on c411e68; 8f41b6e adds only the summary record.
1. Merged: fullrun37 (#37) at c411e68 = main 210e46d + 3 (b246023 D149 seal in v1_collect + data/seal_v1.json + test_fullrun37 +6; cdc89c5 Alistair OK'd the seal as built, 10 Dec; c411e68 merge of main). A fast-forward, no conflict.
2. Manifest check (4 files changed: logs/fullrun37/v1_collect.py, data/seal_v1.json, tests/test_fullrun37.py, summary.txt): MANIFEST, orbit-golden modules, a50 ROW_INPUTS and THRESHOLD_INPUTS, ADOPTED, speedup_reference, params.conf all untouched. No golden.
3. Record: 15.265 (merge 2). Queue: fullrun37 done. Open: mos0, mos1 (held until after the tag, D174).
4. Root tree: detached at main 8f41b6e. It shows an UNCOMMITTED change in quota_pack.py (+61/-6) that is not mine; I left it. Whoever owns it should move it to a worktree and the queue (rule 10).
5. Files: lfs quota /cosma5 (user dc-paga3) 172,718 inodes now (soft 200,000, hard 220,000).
Detail: summary.txt 15.265 (merge 2); suite log logs/mergeq/suite_r26.log.
