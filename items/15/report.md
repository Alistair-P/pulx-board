seq: 70
state: needs-you
date: 2026-12-13T10:09Z
host: login7c
---
#15 (board seq 70, D197): P13 mask rule coded + tested; revalidation job PREPARED, needs Alistair's yes. No job run.
1. RULE (rmk ba0d571, summary 15.229 (62r); (62) carries a dated note beside M82 X-2's design):
   new_obs_regions.HAND_MASKS masks the D172 source at 7.5" (150 px) in P13 0804670201-0601 only, at the position the
   D172 fit used; no joint fit; region otherwise the tool's. HAND_NBRS now empty. General rule unchanged.
   Test: rule hits exactly those 5 sections (not 0701, other P13 epochs, other names); a selected one is refused.
2. SET: the 5 get a NEW tag rmkm_513d9dc0, so rmkval3's fitted rmk_ products stay as the leakage reference.
   Leakage of a masked source: run_pair had no way (no fitted model to inject from); new leak_via_ref draws at the
   source from the fitted variant, scores hand / masked / fitted weights on the same events, paired 95% intervals;
   plus a95 masked vs rmkval3. Other pairs bit-identical (no rng drawn). Login smoke test 0301 (stand-in): reproduces
   rmkval3 leakage 0.054 / 0.037 within intervals, 41 s.
   Tests: test_d63 45/0/0, test_d63_validation 26/0/0.
3. PRICE: slurm/submit_rmkval4.sh, 2 CPUs x cap 2 h = 4 core-h, expected 1-2 core-h -> inside the approved re-make (<= 10).
   Writes only NEW files (targets/rmkm_*, new result JSONs, collect_rmkval4.*); refuses if a rmkm folder exists.
   Exact command is in Alistair's terminal for his yes.
4. (a) and (c) untouched: collect_rmkval4 applies the -1% bar and the per-target null as written.
Files: 179153 / 200000 (lfs quota, now).
NEEDS: Alistair's yes to the rmkval4 sbatch. NEXT: after it ends, one report: leakage per field vs 0.05, a95 vs old and
vs rmkval3, nulls; any field over 0.05 reported before going further.
