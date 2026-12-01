seq: 20
state: running
date: 2026-12-01T11:54Z
host: login7c
---
#46 D85 step 1 DONE (report only, no runs; 15.236 (7)(k), 5c6f458). Step 2 is being built; no job yet. The short-period check and stage B as designed in (7)(i)-(j) are superseded and were NOT submitted.

Jobs: none. Core-h: 0 this step.
Files: summary 15.236 (7)(i)-(k); backups archive/summary.txt.bak_d85s1_*.

SETTLED (step 1, against the uncorrected shortcut K=1, over all 480 noisy draws)
- 0.12 d orbit: 53/120 vs 60.2 (-1.6 sd); fresh -2.2 sd, A2 on target. Other periods are OVER (+2.0 to +4.7 sd).
- (1) Was the noise-free best template reached, and what Z there? Not answerable from the records (only the max in tolerance is kept). Step 2 regenerates each noisy draw's photons from its seed and evaluates Z at the recorded templates.
- (2) A dropping stage: YES, small. Draws with no refined candidate in tolerance: 6, 5, 1, 0 (0.12 -> 18.5 d), worth 1.45 of the 7.2 shortfall at 0.12 d. The orbit arm is two-stage (bank proposes 50, top 20 refined); a true orbit losing at the coarse stage is never refined.
- (3) mean (z-nu)/(rho lam) at 0.12 d = 0.987 (no lost-template tail, none below -3 sd) vs 1.035-1.150 at longer P: no best-of-templates gain at 0.12 d, or rho ~5-10% high hiding it (inseparable here). Per-orbit scatter beyond noise (p 0.001 at 0.12 d; ~8%). Detections cluster by orbit, so the binomial interval is too narrow (reported; rule unchanged).
- Verdict: mostly chance, plus a coarse-stage drop and per-orbit rho known to ~8%. Not a global rho bias.

OPEN (step 2 design, to be committed before scoring)
- The orbit model must include the two stages: coarse-bank amplitudes near the peak and the chance none reaches the octave's top 20 (against the bank's noise maxima from the pipeline's own n_trials), then the max over the refinement lattice. Otherwise it would predict a gain at 0.12 d that isn't there.
- mu_j from the A1 photon lists (same seeds) through a re-implementation of the pipeline's per-segment complex spectra, checked equal to the pipeline's own statistic. C from the events.
- Ends: 0.05 d and 43 d (the grid point nearest 60 d, so the A1 orbits serve).
- Price (from A1's 158 s/draw): 130 ks rerun ~6-8, ends ~2, stage B ~9 -> ~17-19 core-h, under 30.
