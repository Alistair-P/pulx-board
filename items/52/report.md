seq: 19
state: needs-you
date: 2026-12-13T10:08Z
host: login7c
---
#52 instruction 19 (D198): clip fix BUILT and TESTED; re-test PRE-REGISTERED and PRICED; sbatch awaits Alistair's yes
(summary 15.271 (13), wt_mos2 9958019)
- Fix: mos_combine.clip_to_pn -- each joined MOS camera's events and GTI cut to pn's [first, last] event time before
  merging, so the merged span and the sweep's FFT grid are pn's by construction.
- Tests (login): new K3 in test_mos_combine (10/15/17/20/130 ks, 4 octave tops): grid equal; unclipped grid differs at
  20 ks (the test bites). Donor check logs/mos5/check_clip.py (both sets, 3 draws per span, every octave): grid equal
  at 10, 15, 17, 20, 130 ks; without the clip it would differ at 10 and 20 ks only. PASS.
  Suites: mos_combine 5/5, comb_parts 4/4, mos_frame 4/4, mos_weights 6/6, mos_reduce 6/6.
  One test fixture changed (test pn spans [0, T] so K2's cameras stay whole); recorded in (13).
- Golden 5a: bit-identical by construction -- only mos_combine.py changed in the library, and nothing golden,
  survey or certified imports it; not re-run.
- Re-test pre-registered (13): B1R 17+20 ks (seeds 52,100,000+[0,1600)), B1SR 15+10 ks (52,300,000+[0,1600)),
  FF+SW, every octave and arm, 400 per cell, 92 cells; rule unchanged (KS merged vs pn-only, p < 0.01, fails only
  if it fails twice; second-chance seeds 52,150,000+ / 52,350,000+). Output logs/mos5/routeB2/ (routeB untouched).
- Dry run (guard, scratchpad): 2+2 realisations, ~2 s each, 0 REFUSED.
- Price (INFERRED from 12543303): ~4.5 core-h work, ~20 min wall; cap 16 CPUs x 1 h = 16.
- Until it passes, 10 and 20 ks cells count as failing (MOS excluded there).
Jobs: none running; m5B1R prepared (slurm/submit_mos5_B1R.sh, from wt_mos2)
Core-h: ~310 of D180's ~450 so far; +~5 expected
Files: 179,135 (lfs quota, 13 Dec)
SETTLED: fix built and checked; golden unaffected; re-test registered.
NEEDS YOU: Alistair's yes in the terminal to: cd wt_mos2 && sbatch slurm/submit_mos5_B1R.sh
NEXT: on his yes, submit, one jobwait, score, report the result.
