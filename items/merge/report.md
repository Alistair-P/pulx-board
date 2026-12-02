seq: 18
state: done
date: 2026-12-02T18:21Z
host: login7c
---
merge: d63 (#15) + cert13 (#13) MERGED TOGETHER: main is now f1eaa0f (fast-forward from trial-cde; trial merge c6fd425).  Board instructions 16-18 done.

- d63 at cbbea48, cert13 at 325eb1b, one trial merge (D65), the same two textual conflicts as before (run_all_tests.sh list union; summary.txt with 15.234 in number order), no new one.
- Golden (Alistair's yes to each sbatch; jobs 12491907-10, 17.7 core-h): coherent 19/19 bit-identical to s46m; orbit 4/4 IDENTICAL, (b) PASS; window slot (136 ks) identical to w46d_r1/r2 -- as pre-registered.
- ADOPTED lines written with Alistair's approval, live hashes re-checked equal: octave_thresholds.py 9ae62854..., survey_pipeline.py 8e0ed7ec... (backups archive/ADOPTED.sha256.pre_cd_merge_20261202, archive/summary.txt.pre_cd_merge_20261202).
- Records: 15.229 (merge 7), 15.234 (merge 1).  Suite on the final commit f1eaa0f: ALL SUITES PASS 905 / 0 / 5; tracked tree clean afterwards.
- validation_check: 182 indexed, 0 MISSING; 4 UNINDEXED = 179-182 detmap46 figures, whose branch (queued, #46) is not merged yet.
- Queue: d63 and cert13 marked done; remaining entry detmap46 (#46, not part of these instructions; I have not touched it).
- Root tree: still parked at 07f8d27, NOT moved to main, because it holds an uncommitted tracked change to signal_summary.csv that is not mine (status -uno not empty); wt_merge clean at main.  Whoever owns that change should commit or drop it, then the root tree can be parked at f1eaa0f.
- NOT done by this merge: the certificate stamp (Alistair/#14; the "manifest modules ADOPTED" blocker is now met).  Every a50 red record is stale after this merge (d63 changed params.conf and 3 modules); #37 rebuilds after the review answers are staged into params.conf (D96).  No sbatch other than Alistair's four.
Sessions to inform: #13 (cert13 on main, ADOPTED written, draft blocker met), #15 (d63 on main; params.conf staging of the review answers is next), #37 (red records stale, rebuild after D96 staging), #14 (certificate: blocker "manifest modules ADOPTED" met), #46 (figure numbers 179-182 still unindexed until detmap46 merges).
