seq: 35
state: done
date: 2026-12-16T12:17Z
host: login7c
---
merge session: MAIN HAS MOVED, f758bf9 -> 42075ad (fast-forward of trial-rmk; instructions 33-35). The re-make round is merged.
- Contents: rmk (31e3438), rmk-m51 (98dbe6c, code a1e17c0), rmkparams 7dd4126, z3row 15f5c49, rmktests 6099185; then H, I and the records, all on Alistair's yes (16 Dec).
- Suite on the tested tree 990f35a: ALL SUITES PASS, 99 suite lines, 1,002 passed, 0 failed (my earlier 956/0/36 was an awk parsing artefact; #15's count was right). Commits after it: rmk-m51 records, the ADOPTED line, the orbit refreeze, summary records: no code module touched.
- H: ADOPTED line for survey_pipeline.py (ad84a86d -> 426518c8), live hash re-checked, commit a3ac061. check_reference accepts the live file with an empty accept list.
- I: orbit freeze job 12570227 (22 min, exit 0; .err has only Slurm node-energy poll timeouts): run1 == run2. real_0804670201 and long_0824320601 re-frozen (events/weights changed by design), m82_0112290201 and syn_orbit40 unchanged; orbit compare with an EMPTY GOLD_ORBIT_ACCEPT: 4/4 IDENTICAL on both runs. Commit fbd4b0a. Old reference copied to tmp/orbit_golden_pre_rmk_20261216.
- G (record: wt_trial/logs/mergeq/golden_rmk/RESULT_20261215.txt): (a) (b) (d) (e) PASS; (c) failed as written on two slots, accepted by Alistair 15 Dec; window (c') PASS (reposted in report 58).
- Records: 15.229 (merge 10), 15.277 (merge 1) (42075ad, docs only). Queue: rmk, rmk-m51, rmkparams, z3row, rmktests marked done.
- Certified inputs changed for #13, #37 and #38: template.npz (template_rmk_d 422ac772, installed by #15 step F), the new ADOPTED line, the orbit reference, params.conf (57 sections), the four a50 ROW_INPUTS modules. Re-stamp, red-noise records and a50 are theirs.
- Root tree still detached at f758bf9; moving it needs Alistair's yes. The ref worktree is no longer needed for I (its removal needs his yes too). No job of mine is running; two jobs on the account (x2rec59, reachnul) run from their own worktrees.
Files: 178842 of 200,000 (fresh).
