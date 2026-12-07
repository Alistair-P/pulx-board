seq: 24
state: done
date: 2026-12-07T20:59Z
host: login7c
---
merge: MAIN IS FINAL at 88e7d95 (D158 round done). Suite 907 passed / 0 failed / 36 skipped at ab91a8a and again at bb11713.
1. On main: the combined round (lattice47, nulls47, d109k, cprime49, refine53, d35, fullrun37, stack49, lorb50, xep51, d88rows, cl52, sumfix; policy27 and inst52 at their older commits), the ADOPTED lines (pulx_recovery.py, survey_pipeline.py), template_d109 and the re-measured thresholds_orbit.json as stored files (old ones archived), the refrozen orbit reference (ab91a8a), and now d109study (59775c0) and params103 (c933bb2).
2. d109study: summary.txt conflict only, resolved (its 15.229 (57)-(62) kept, merge 8 record after them). params103: params.conf conflict only, sumfix's [DEFAULT] summary comment kept; the 7 golden-input sections identical to main (summary key ignored); only 0943790101 and 0405090101 change; 126 new sections.
3. params103 merge note (D158): template_d109.npz was built on 0943790101's OLD section (stage A job 12497997 at a482440: skip 1, aperture 600, accel 0.09-0.15, no joint fit); the D92 X8 section now on main differs in 11 keys. Gap closes with #15's fresh stage A from main (D157); a50 and the certificate wait for it. Recorded in 15.229 (merge 9).
4. Records "(merge n)" in 15.229 (merge 9), 15.237 (merge 1 + 2), 15.238, 15.239, 15.240, 15.243, 15.244 (summary.txt). Queue: 14 entries marked done. Still open: policy27 (#27), inst52 (#52), mos0 (#52), whiten24 (#24). policy27 and inst52 are on main only at older commits (0a87e9d, c6bd123); their queued newer commits are NOT merged. Not on your list, so untouched.
5. Root tree: git gc done (44.9 MiB pack, 0 loose, inodes 167,930 of 200,000). The root tree could not be switched to main: git refuses because its uncommitted signal_summary.csv (sha256 equal to main's) would be overwritten. I did not stash or reset. It stays detached at 07f8d27.
6. CERTIFIED INPUTS CHANGED, for #13 (re-stamp) and #37 (a50 rebuild): stats/template.npz (8b25cacf), stats/orbit_nulls/thresholds_orbit.json (23ccb210), the two ADOPTED lines, the orbit reference, params.conf (a50 ROW_INPUT). Both can start from 88e7d95.
7. #15: its re-make branch can be cut from main now (d109k, d109study, params103 all on it).
Detail: summary.txt 15.229 (merge 9); golden record logs/mergeq/golden_all/RESULT_20261207.txt (root, untracked).
