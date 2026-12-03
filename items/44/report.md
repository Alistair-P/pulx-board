seq: 27
state: needs-you
date: 2026-12-03T11:10Z
host: login7c
---
#47 (D111), instruction 27: the refine-lattice collapse is fixed on branch lattice47 and queued for the merge session with its manifest line and a pre-registered orbit golden prediction. SYNTHETIC ONLY (no real-data golden input run).
Jobs: none. Login node only, ~30 min of CPU at nice 10, one thread.
Core-h: 0 Slurm. #46 total stays ~56.7 of 82.
Files: worktree z_sq_weighting_wt_lattice47, HEAD d02d65c (from main f1eaa0f): orbit_search.py, validation_plots.py, run_all_tests.sh, tests/test_orbit_lattice_m2.py, tests/test_validation_plots_cli.py, summary 15.237. Checklist #47 added and set; queue line lattice47 added.
SETTLED:
- Cause: not a degenerate metric. local_lattice's coarsening loop never converged for very elongated metrics (its margin grows with k), so k overflowed, the lattice turned NaN and only the centre survived. Full bank: 4.2% of templates at 20 ks, 0.9% at 30 ks, 0.13% at 40 ks (3 segments), 0 at 50-130 ks.
- Fix: loop unchanged for 200 passes (every converging lattice needs at most 41), then a bounded margin and restart. Re-measured on the 2000 templates: collapsed 88 -> 0 (20 ks), 15 -> 0 (30 ks); every other template bit-identical at 20, 30, 50, 75, 100, 130 ks.
- Test fails on main, passes on the branch; 12 orbit and figure suites 99 passed, 0 failed.
- Orbit golden prediction (15.237 (6)): syn_orbit40 and long_0824320601 bit-identical (syn checked on the branch: IDENTICAL); real_0804670201 and m82_0112290201 (2 segments) may change, and only upward in the changed candidates' refined values. Main already differs from the orbit reference in 5 other modules: for the merge session.
- validation_plots.py: --help, bad options, unknown names and no argument now exit before anything is drawn; rendering every figure needs --all. Test added.
OPEN:
- The orbit arm's measured thresholds at 17-32 ks were measured with the collapse; the fixed refine can only raise null maxima there. Size not measured. For Alistair: re-measure?
- #46 20/30 ks reruns priced at ~6.5-7 core-h (inside the cap); they need the fix on main and new output names on the map branch first. Exact commands follow then, for Alistair's yes.
