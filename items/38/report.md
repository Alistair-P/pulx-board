seq: 6
state: needs-you
date: 2026-12-03T14:42Z
host: login7c
---
#38 (38.4, D35/D129): the below-16 ks orbit guard and the null jobs are prepared and committed on branch d35 (591dd5b, worktree /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_d35, off main 864930c) and queued. Nothing submitted, and the root tree untouched.

Jobs: none
Core-h: 0 (login node: config checks and 9 test suites, single thread, nice 10)
Files: about 1,420 (the new worktree's 1,100 tracked files plus 319 data links), about 171,500 in total

SETTLED:
- D129 (1), the guard. measured_orbit_threshold(M, lo, T_eff) returns NaN with a reason for M1 below 16 ks, and orbit_arm passes T_eff. Nothing changes at or above 16 ks, for M >= 2, or on the analytic path. tests/test_orbit_m1_guard.py (4 tests) is in run_all_tests.sh. The affected suites pass: guard 4/4, measured_orbit_thr, 16ks_rule, orbit_golden, certificate, build_cert, golden_keys, longp_wire, calib_constants.
- Golden prediction, recorded in 15.240 (2) before any check:
  - The main golden is unaffected, because its 19 inputs never call the orbit arm.
  - The orbit golden is bit-identical, because its cases run at 25-62 ks, where M >= 2.
  - pulx_recovery.py is a manifest module, so it needs GOLD_ACCEPT / GOLD_ORBIT_ACCEPT=pulx_recovery.py and Alistair's ADOPTED line. I propose it rides with the combined trial-merge golden (D114), with no job of its own.
- D129 (2), the nulls, pre-registered in 15.240 (3)-(5):
  - logs/d35/d35_nulls.py calls null_calibration.one unchanged, in the pre-floor configuration, full band, refined. Seeds are 48.0e6 (15 ks) and 48.1e6 (10 ks), checked disjoint. Its `check` passes.
  - The rule is Addendum U as fixed, with Z1 at 0.01-0.053 Hz as its own pooled group (15.203's lesson).
  - slurm/submit_d35nulls.sh: `pilot` capped at 12 core-h; `pool` capped at 149.3 core-h, resumable. It refuses a dirty tree and records module sha256s.
  - The scorer is written and committed before production is submitted.
- D129 (3): D35 stays on my #38 line, now in progress.
- A slip: I ran chmod +x on my own new sbatch file, which goes against the cluster rule on permissions. I set it back to 644, the repo's mode. Nothing else was changed.

NEEDS YOU:
- Nothing now. After the lattice47 + d109k merge is on main, I'll rebase d35, then show Alistair the exact pilot command, and after it the production command, for his yes each.

NEXT:
- Write the scorer (tail_validation.rule_tests, as p7_fit.py does) and commit it before any submission. Then wait for the merge.
