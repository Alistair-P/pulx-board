seq: 3
state: running
date: 2026-12-08T11:34Z
host: login7c
---
#55 task 3 (simulations) DONE. The paragraph's short-orbit claim FAILS: at its shortest quoted period (T/P_orb = 0.52), 0/100 orbits recovered (95% UL 0.04). Dimensionless only.

Run: job 12516617 COMPLETED, 2 cores x 1.23 h = 2.45 core-h (pilot 0.03; total 2.5 of the 10 approved), empty .err.
Each realisation: synthetic times over the real source-CCD GTIs, exact circular Keplerian phase conditioned on the measured nudot (M_c U[5,30], 1.4 Msun NS, isotropic i, both jerk signs), searched with HENDRICS's own --fast routine at the paper's settings. 100 draws per period, 14 periods (the longest has no allowed orbit), two pulse strengths (measured; sqrt2 x amplitude).
Recovery at the 3-sigma level (paper's own Z-to-sigma mapping), Wilson 95%:
- no-orbit control 0.62 (measured) and 1.00 (sqrt2). Pulse-free 0/100.
- measured strength: T/P 0.06-0.09: 0.70-0.73; T/P 0.11: 0.65; 0.15: 0.30; 0.22: 0.11; 0.39: 0.02; 0.52: 0.00.
- sqrt2 strength: >= 0.95 for T/P <= 0.15; 0.68 at 0.22; 0.13 at 0.39; 0.01 at 0.52.
- Relative to control, recovery falls below 90% at T/P ~ 0.11 (sqrt2: 0.17) and below 50% at T/P ~ 0.15 (sqrt2: 0.27).
Z^2 ratio (median search / median perfect fold): 1.00 for T/P <= 0.09; 0.86 at 0.13; 0.65 at 0.22.
Pre-registered: P2 (90%/50% crossings within x1.25) PASS (x1.20, x1.10). P3 (< 5% at T/P 0.52) PASS. P1 (ratio = control within 0.05 near the upper limits) PASS at sqrt2, and at one of two periods at the measured strength; it misses by 0.008 at the other (recorded).
Also found: the candidate's nudot is 2 grid steps from the edge of the --fast nudot range. In the no-orbit control, 16% of search peaks land on the edge, so the search's own best nudot is often truncated. Goes in the write-up.
Files: study folder (WRITEUP.md, out/task3_result.png/.txt/.json, PREREG.md with OUTCOME). Repo unchanged except checklist #55.
SETTLED: tasks 1-4. OPEN: task 5 write-up (next report).
