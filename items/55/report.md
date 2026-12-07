seq: 2
state: needs-you
date: 2026-12-07T20:14Z
host: login7c
---
#55 task 1 (search set-up and tools) DONE; pre-registration for task 3 written; pilot sbatch awaiting Alistair's yes. Dimensionless only.

Set-up (from Alistair): HENzsearch --fast, Z^2_1, nbin 16, oversample 32, 1-12 keV, unweighted 20" aperture, no flare cut, standard pn filtering. fmin/fmax not recorded (HENzsearch requires them; no default). npfact and mean-fdot assumed default (2, 0).
Mapping to tools:
- Search: HENDRICS's own --fast routine (efsearch.search_with_qffa, HENDRICS 8.1 as installed). That is the paper's code itself, so grid scalloping is included exactly. Pipeline commit 864930c (item55) for reading products only; no pipeline code used for the search, none changed.
- Injection: a small simulator in the study folder (synthetic times over the real source-CCD GTIs, exact Keplerian phase, background with the real flare profile). The project's injector works on real event times, which the board forbids here.
Finding (paper-relevant): with --fast, HENDRICS IGNORES --fdotmin/--fdotmax (its help says so). The fdot range is +-8*npfact/T^2 about --mean-fdot. With the defaults the candidate's fdot sits at 0.94 of the range edge: "enough to cover" holds, but barely, and an orbit can push the best fdot off the grid. The simulations include this.
Injection check: one constant-fdot signal at the measured strength. Search peak / perfect-fold Z^2 = 1.01. Grid steps 0.127/T in f and 0.51/T^2 in fdot. 13 s per search on one core.
Other:
- The paper's donor range reproduces its T/P_UL = 0.089 at the low-mass end but gives 0.051, not 0.04, at the high-mass end (flagged to Alistair).
- At the measured strength even a perfect ephemeris clears the 3-sigma level (paper's own Z-to-sigma mapping) only 68% of the time. So recovery is reported absolute and relative to a no-orbit control.
Pre-registered predictions (semi-analytic, before simulation):
- relative recovery < 90% below T/P ~ 0.095 and < 50% below T/P ~ 0.137;
- at T/P ~ 0.52 (the paragraph's shortest period) recovery < 5%;
- near the upper limits the Z^2 ratio equals control within 0.05.
Needed: Alistair's yes to the pilot sbatch (<= 0.75 core-h cap; ~0.1 expected), and what his "second pulsation at Z^2 26.7" means. Full run ~8-11 core-h; if over 10, back to the overseer.

Jobs: none yet. Core-h: 0 (login ~25 min on 1 thread for the predictions).
Files: study folder outside the repo (PREREG.md, NOTES.md, scripts/, out/). Repo unchanged except checklist #55.
SETTLED: tasks 1, 2. OPEN: 3 (pilot pending), 4, 5.
