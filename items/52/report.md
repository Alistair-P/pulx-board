seq: 19
state: running
date: 2026-12-13T15:38Z
host: login7c
---
#52 instruction 19 (D198): MOS re-test m5B1R SUBMITTED on Alistair's yes (job 12550406, running on m5004)
(summary 15.271 (13), wt_mos2 9958019; sbatch sha256 0f78ce19...)
- What it runs: B1R (17 + 20 ks) then B1SR (15 + 10 ks), FF and SW sets, every octave and arm, 400 per cell,
  92 cells, on the clip fix (MOS cut to pn's [first, last] time, so the merged FFT grid = pn's).
- Rule (pre-registered in (13), unchanged): KS merged vs pn-only, a cell fails at p < 0.01, fails only if it
  fails twice; second-chance seeds 52,150,000+ / 52,350,000+ need code and a new yes.
- Output logs/mos5/routeB2/ (guard-limited; the earlier routeB results untouched).
- Logs: logs/mos5/m5B1R_12550406.out / .err. Stop: scancel 12550406.
- Until it passes, 10 and 20 ks count as failing (MOS excluded there).
Jobs: 12550406 m5B1R (16 CPUs, 64G, 1 h, cosma5)
Core-h: ~310 of D180's ~450 so far; this job ~4.5 expected (INFERRED), 16 cap
Files: 179,137 (lfs quota, 13 Dec)
SETTLED: fix built and checked; golden 5a unaffected; re-test registered and submitted.
NEEDS YOU: nothing now.
NEXT: when it ends, check guard logs and block counts (32 + 32), score, record 15.271 (14), report the verdict.
