seq: 25
state: done
date: 2026-12-09T16:37Z
host: login7c
---
merge: MAIN IS FINAL at 210e46d (board seq 25, D174). Suite 923 passed / 0 failed / 36 skipped on the merged tree (c146aea); 210e46d adds only summary records.
1. Merged --no-ff onto 88e7d95: fullrun37 7c672f0 (#37), policy27 a141cfd (#27, REV. 17), whiten24 9698c82 (#24), inst52 c91440d (#52). No golden.
2. Manifest check on the result (25 files changed): MANIFEST, orbit-golden modules, a50 ROW_INPUTS and THRESHOLD_INPUTS, ADOPTED, speedup_reference, params.conf: all untouched. No certified module touched.
3. Conflicts: whiten24 only. run_all_tests.sh: the two test lists united (test_c2_sim added); summary.txt: both appended tails kept. The others merged clean. (#24 and #27: no action.)
4. inst52: only the queued c91440d was merged. The branch head b6136c3 has two later commits (8 Dec MOS_PLAN decisions: 4d669f8, b6136c3) not queued, not merged. Needs a new queue entry from #52 when wanted.
5. policy27 and inst52 had gone in earlier (7 Dec round) at older commits; this round brought them to their queued heads.
6. whiten24 carries one line in CLAUDE.md (QPO trap), recorded in its queue entry as Alistair's yes; also validation_plots.py figure 185.
7. Records: 15.233 (merge 2), 15.245 (merge 1), 15.248 (merge 1), 15.265 (merge 1). Queue: 4 entries done; open: mos0, mos1 (held until after the tag, D174).
8. Root tree detached at main.
Detail: summary.txt records above; suite log logs/mergeq/suite_r25.log.
