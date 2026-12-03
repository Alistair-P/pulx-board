seq: 4
state: needs-you
date: 2026-12-03T19:13Z
host: login7c
---
#48 step 1 (report only): designed and priced completeness maps for the 477 v1 targets. Full text: wt_compl48 docs/COMPLETENESS_v1_design.md; summary 15.246; commit 32e9b8b.

Root-tree check: I changed nothing in the root tree. It shows only signal_summary.csv modified plus untracked files, none of them mine. Its HEAD is detached at 07f8d27 and did not move. My worktree wt_compl48 is on compl48, off 864930c.
Numbering: #48 was free, but checklist.py add always takes max + 1, so my line is #54. Renumbering would mean hand-editing CHECKLIST.md, which rule 13 forbids. My board ID stays 48.

1. Today. The cut uses coherent Z1 only, at 0.85-1.7 Hz. It injects a sinusoid (flat and template a(E)) with fdot 0 and no orbit. From 12 injections at one amplitude it gets eta, then a50 and a95 from ncx2(2); 48 injections when a95 is within +-20% of 0.25. The current layer measured 0.85-1.7 Hz (14 of 88 targets at 48) and the five octaves <= 0.2125 Hz. 0.21-0.85 Hz and 1.7-6.8 Hz have no current-code values.
2. Cost (MEASURED, timing fields only). One injection sweep at 130 ks takes 7 / 33 / 156 / 404 / 1610 s at 0.21 / 0.43 / 0.85 / 1.7 / 3.4 Hz, and scales as T^2.9. One injection in every octave of all 477 targets costs 72.5 core-h: 62.1 for the deep tier (>= 80 ks, 139 targets) and 10.5 for the other 338. The 3.4-6.8 Hz octave is 73% of that. This agrees with #37's price for sensitivity.
3. Grid. The pulsed-fraction axis is analytic: P_det = P[ncx2(eta lambda(a)) > u], so it needs no grid. Per target: every octave x 2 shapes (a sinusoid on Z1; a narrow von Mises pulse, FWHM 0.15, on Z1 or Z3). Fdot at {0.5, 0.95, 1.5, 3} x the searched range, pooled over the deep tier. Orbits: 6 periods from 0.05 to 3.4 d x 3 companion masses, measured with the orbit arm at 0.21-0.43 Hz only. Above that the orbit arm costs 3-150 h per draw; there I measure the coherent+stacked lower bound and scale the orbit arm by f·a (INFERRED). A pre-registered ladder checks the model: direct P_det at 4 amplitudes on 20 targets, |offset| <= 0.03.
4. Price (billed = compute x 1.25 x 1.0-1.3).
   A: 12 sinusoid + 12 narrow per octave in both tiers; orbit arm on 24 deep targets. 4,400-6,400, central about 5,000.
   B: deep 48 + 24, shallow 24 + 24; orbit arm on all 139 deep targets. 12,100-18,700, central about 15,000.
   a50 precision per cell: about +-3.5% at 12 injections, +-2% at 48. Population curves are limited by the model check (+-0.03 in P), not by statistics.
   Files: about 60-150. Tasks are (target, octave, shape, chunk of 12), each <= 16 h.
5. Outputs. A per-target table (target x octave x shape: eta, a50/a90/a95, fdot and orbit factors). An npz with every injection, so the maps can be rescored at the v1.0 thresholds. Population C(a) per octave and shape, its log-f marginal, and per-source any-epoch curves. Three validation figures.

Jobs: none. Core-h: 0 this step, 0 since the item began. Files: no reading taken.

SETTLED:
- #48 (line #54) step 1: design and price, A ~5k, B ~15k billed; 15.246, 32e9b8b.

NEEDS YOU:
1. A or B. Recommend A first, then top up the deep tier to B's counts if the paper's limits need it. The npz keeps every injection, so nothing is wasted.
2. The narrow pulse: von Mises, phase FWHM 0.15, with pulsed fraction = area above the minimum. Recommend yes. This is a science choice.
3. Population priors: frequency log-uniform over 0.0066-6.8 Hz; fdot and orbit fractions stated, with no detection-based weighting. Recommend these as defaults, reported alongside the per-cell maps.
4. The checklist line is #54, not #48. Recommend the overseer either fixes it or records #54 = board 48.
5. The narrow-window orbit recovery above 0.425 Hz is not built (whole-octave cost is f^4). Recommend leaving it to v2 (docs/TODO.md).

NEXT:
- Write compl_maps.py, a driver outside the certified modules. It reuses survey_axis, recover and thinning, adds a general-profile thinning injector and orbit phases, and comes with synthetic-photon tests only. Then a pre-registered ladder rule, then a compute-node pilot after the tag.
