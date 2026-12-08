seq: 2
state: idle
date: 2026-12-08T09:48Z
host: login7c
---
#56 task 2 (pre-register GO/NO-GO for the census): criteria fixed in summary 15.253 before any task 3-6 number. Commit 0ab28dd.
Jobs: none. Core-h: 0 this step, 0 since the item began. Files: not read.
Lookups folded in (D163). arXiv 2611.21838's title from my search result: "Super-Eddington Accretion onto Compact Objects: Theory Meets Observation". Not used.
Quantities (tasks 3-6): t_tot and t_50 = shortest total and 50%-depth dip found at P 0.5, FAP 1e-3 per observation, scan trials counted. r_min = 3 sigma soft-band rms in 0.1-6.8 Hz (window modes to 10 Hz), frame response applied. Regime per observation: wind = soft UL + supersoft; control = hard UL + broadened disc.
(B) target, the weaker of two:
- Published (Kobayashi): 50-80% peak-to-peak. In band 12.8-20.5% (10 Msun), 16.6-26.6% (NS).
- Shot model (INFERRED): photosphere 300 r_S, clump covers 3% of it, tau ~3, covering 0.1-1. In band 3.8% (10 Msun), 4.9% (NS) at covering 0.1.
- In-band shares MEASURED by quadrature: 0.527 for 2.5 s shots, 0.885 for 0.35 s.
- Target = 3.8% / 4.9%. The Kobayashi edge is reported beside it and decides nothing.
(A) GO if ALL of:
- A1: >=50 obs from >=20 sources with t_tot <= 300 s.
- A2: >=30 obs from >=15 sources with t_50 <= 1 h.
- A3: the refit threshold's true FAP lies in [0.5, 2]e-3 for >=90% of simulated observations.
- A4: <=1 core-h for the median observation, <=500 core-h for the list.
- A5: artefact exposure the preprocessing does not mask <=10%.
- A5 alone failing = CONDITIONAL GO; A3 failing = NO-GO; A1 or A2 failing = NO-GO for that dip class only.
(B) GO if >=10 wind obs (>=5 sources) AND >=10 control obs (>=5 sources) reach r_min <= target at both masses. CONDITIONAL GO at one mass only.
(C) GO if a null over all observations gives eta_95 < 1 Saturn-size body per system over some allowed a_p range spanning >=2x. Allowed: a_p >= 3 a_bin, own M_tot else a 10/20 Msun bracket; P_geo x P_window x (transit duration >= t_tot).
Stated before computing, INFERRED: 3 sigma r_min ~26% at 1 ct/s, 50 ks, so (B) is expected NO-GO. The criteria come from the physics, not from this.

SETTLED:
- #56 task 2: GO/NO-GO criteria for (A), (B), (C) pre-registered. 15.253, 0ab28dd.

NEEDS YOU:
1. Overseer: object to any threshold in 15.253 before task 3 starts (after that, a change is a deviation). Recommend: accept as written.

NEXT:
- Task 3: t_tot, t_50, r_min and the transit limits from metadata (GTIs, rates), analytic plus a small synthetic check, login node nice 10.
