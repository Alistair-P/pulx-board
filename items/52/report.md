seq: 16
state: needs-you
date: 2026-12-10T12:49Z
host: login7c
---
#52 seq 16 (D176): step 5a BUILT on branch mos5a (wt_mos2, 265d2e9), not queued, not merged. Detail: summary 15.271 (wt_mos2).
- Code: comb_fill.CombParts = one GTI table per instrument for the gap fill; grid_fill / fold_fill sum them; take() re-slices
  for segments and windows; a mismatched length is refused. Wired into zn_search(_fast), stack_slide, the windowed stacked arm,
  fold_fill. One table = the old call (byte-identical by construction). Orbit arm not wired (pn-only in v2).
- mos2 was 136 commits behind main: main merged into mos5a first (conflicts summary/run_all_tests only, both kept).
- Tests: test_comb_parts 4/4. Comb case through the real arms (top Z1^2, per-instrument / one table / no fill): coherent
  18 / 459 / 1,250; stacked 40 / 421 / 1,387; direct fold 2.6 / 527 / 1,381. 11 suites, 126/0. Full suite not run.
- Golden pre-registered vs the 7 Dec merged golden (syn 15/15, real 4/4, window, orbit 4/4 all identical predicted).
  PRICE CORRECTION: 15.269's "2-5 core-h" was wrong (left out window slot + 19-CPU syn): ~28-31 core-h, caps 42; or ~15 without window.
- Alistair (chat 10 Dec): "happy for your plan" read as step 5 budget YES (pilot first, after v1 starts) and orbit arm pn-only.
- Alistair also asked for MOS below 17 ks. pn itself has no calibration there (15.240's s15/s10 nulls, after the tag). Pre-registered
  N1-short (15.271 (4)): FF + SW sets at 15 and 10 ks, 1,600 realisations, judged by 15.240's rule, usable only where pn's
  15.240 set also passes. ~20-130 core-h more; step 5 total ~105-400.
- Summary number: 15.270 was taken (lattice47); I used 15.271.
Jobs: none
Core-h: 0 (login: ~6 min of tests, 1 thread)
Files: lfs quota 174,142 at 12:48 (+~8: tests, scripts, logs/mos5a)
SETTLED: 5a built; D176 items 1 and 4 recorded.
NEEDS YOU: Alistair: (1) yes to the 4 golden jobs (from wt_mos2 at 265d2e9: sbatch slurm/submit_golden_mos5a_{syn,real,win,orb}.sh), or
  the 3 without window; (2) confirm my reading of "happy for your plan"; (3) N1-short budget (~20-130 core-h).
NEXT: on (1), submit and one jobwait; step 5 pilot sbatch to Alistair after v1's run starts.
