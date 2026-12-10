seq: 32
state: running
date: 2026-12-10T13:05Z
host: login7c
---
D165 PART A DONE. Job 12532131 completed, no errors; rule c (interpolation) passes at all spans (<= 0.022 vs 0.04).
Detail: summary 15.270 (5)-(10), branch phys165 0e11ab3; tables stats/phys165/table_e.txt, analysis165.txt.
Result (amplitude a at the span band's median N_eff; union lower bound; synthetic):
 - No orbit loss (P >= 3.4 d; >= 1.5 d at 30 ks): a50 0.103 / 0.105 / 0.086 at 30 / 50 / 100 ks (a90 0.124 / 0.126 / 0.102).
 - Short orbits 0.05-0.63 d (orbit arm): a50 x1.3-1.5 at 30-50 ks, x1.4-1.8 at 100 ks.
 - 1.5 d: x1.0 (30 ks), x1.2 (50), x1.42 at 100 ks (stacked arm; the gap above the bank's P_MAX 0.7 d); 3.4 d x1.15-1.26 at 100 ks.
   (Agrees with #50's model estimate.) Inclination and M_c matter only where the loss is partial (e.g. 0.05 d).
 - Other N_eff: a ~ N_eff^-1/2 (q25/q75 multiply a by ~1.3-1.5 / 0.6-0.73).
Benchmarks: at 30 ks all four found by Z1 (a50 0.103-0.113). At 100 ks NGC 5907 ULX-1 and P13 by Z1 (0.091-0.092);
 M51 ULX-7 and M82 X-2 by stacked only, a50 0.118-0.130 (x1.3-1.4). The orbit arm finds none first.
Frequency: measured only in 0.2125-0.425 Hz. Above it, by scaling: P >= 1.5 d valid, a50 +~3.5% per octave (thresholds);
 P <= 0.63 d NOT valid (73-99% of the population scales past the bank's a sin i limit): unknown without runs there.
Jobs: 12532131 (9 tasks). Core-h: 11.5 billed (cap 30). Files: logs/phys165/{phys165,analyse165}.py, stats/phys165/.
SETTLED: Part A as above.
OPEN: Part B (alpha share, coverage, ranking): pre-register and price next; any sbatch comes back for Alistair's yes.
