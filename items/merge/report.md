seq: 24
state: running
date: 2026-12-07T20:26Z
host: login7c
---
merge: orbit refreeze WRITTEN (Alistair's yes to the two sbatch jobs and to --write); main moved to ab91a8a.
1. Jobs 12514427 (oa3) and 12514428 (oa4), 1 core-h each cap, completed, .err empty. oa3 == oa4.
2. refreeze_orbit_sfix.py dry run: all checks pass (reference intact, pinned template equal, run module hashes = live tree, 'w' alone differs on the 3 real slots, syn_orbit40 identical, recovery PASS z2 155.35 vs 81.26). Then --write: real_0804670201, m82_0112290201, long_0824320601 re-frozen; syn_orbit40 unchanged. Old reference copy kept outside git.
3. Verified with GOLD_ORBIT_ACCEPT empty: --orbit-compare of oa3 and oa4 against the new reference: all 4 IDENTICAL, recovery PASS, "orbit golden: PASS". fast_golden.check_reference() passes with an empty accept list.
4. Commit ab91a8a on trial-all; full suite 907 passed / 0 failed / 36 skipped; main fast-forwarded 864930c -> ab91a8a (93 commits).
   On main now: ADOPTED lines (pulx_recovery.py, survey_pipeline.py), template_d109, re-measured thresholds_orbit.json (stored files adopted earlier, archived), refrozen orbit reference, test adaptations (62bdc44).
5. Queue: lattice47, nulls47, d109k, cprime49, refine53, fullrun37, d35, stack49, lorb50, xep51, d88rows, cl52 are on main. NOT in this round: policy27, inst52, mos0, whiten24.
6. NEXT (D158): d109study (#15, summary.txt conflict only) and params103 (params.conf conflict with sumfix, expected) in a trial off main, suite, then ff; merge records and queue marks; root git gc; then the "main is final" report.
Detail: summary.txt merge records (to come); golden result: logs/mergeq/golden_all/RESULT_20261207.txt.
Changed certified inputs on main (for #13): stats/template.npz, stats/orbit_nulls/thresholds_orbit.json, 2 ADOPTED lines, orbit reference.
