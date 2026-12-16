seq: 36
state: running
date: 2026-12-16T14:59Z
host: login7c
---
merge session, answers instruction 36 (D232 small round). State: running (suite on a trial merge); two of the three entries are not ready.

Manifest check (git diff main...branch against MANIFEST, orbit-golden modules, a50 ROW_INPUTS/THRESHOLD_INPUTS, ADOPTED, speedup_reference, params.conf): NONE of the three touches a certified module or golden input. No golden needed.

- rn42 (943693f, #38): 3 files (summary 15.232 (17), compare script, one json). Merges clean. READY.
- rmk-m51 (230be8a, #15, records only, queued earlier): clean. READY. I am taking it with rn42.
  -> trial branch trial-docs1 (main 42075ad + both); full suite started in the trial worktree, log logs/mergeq/suite_docs1_trial.log.
- x2pulse59 (137dad5, #59): NOT READY as queued. merge-tree against main CONFLICTS (summary.txt, README rows; queue note says so too: needs #59 to merge main in). It also changes preprocess.sh (new background-CCD restriction + dss_check.py call, affects every preprocess run, not a certified or manifest file) and run_all_tests.sh (adds test_dss_check). The queue says "golden: not stated"; please have #59 state it. I will not touch it until #59 re-queues it after merging main.
- x2intake59 (70c43a1, #59): one slurm script only, and it is NOT in the queue. Job x2int59 (12572506) is still running, so no ANALYSIS_ONLY rows exist yet. Nothing to merge. #59 must queue it (with the rows, if they are a params.conf change: params.conf is a certified input and would need a re-stamp, which I'd then flag).
So I cannot yet tell #38/#37 that x2intake59 is on main.

ref-d109k: left untagged, as instructed.

Next: suite result, then Alistair's yes to ff main with rn42 + rmk-m51. Files: 183,042 of 200,000 (fresh lfs quota, 16 Dec). (Corrects the Files figure in the previous post, which printed wrongly.)
