seq: 2
state: needs-you
date: 2026-12-07T19:45Z
host: login7c
---
#55 task 2 (analytic jerk check) DONE; task 1 waiting on Alistair (search grid, threshold, donor range). Dimensionless only (blinding).

Outcome
- (a) Over the real GTIs, rate-weighted, the residual left after the (phase, nu, nudot) fit has rms = nuddot*T^3/343 (uniform: /318). That is 1/57.1 of the naive (1/6) nuddot T^3 (uniform 1/52.9). Epoch at start or mid gives the same, as expected.
- (b) The paper's search uses Z^2_1. At the paper's own jerk value its loss figures check out: Z^2_1 keeps 97.2% (loss 2.8%). The Gaussian approximation is good to 0.2%.
- (c) FAIL of the logic, not the arithmetic. The paper's jerk "bound" nudot*Omega at the upper-limit period P_UL is where the true jerk is zero (A = |nudot|). At shorter periods the worst-case jerk grows as Omega*sqrt(A^2 - nudot^2) with A ~ P^-4/3. It exceeds the paper's value for P below ~0.9 P_UL.
  Worst case (M_c at max, edge-on), exact circular orbit, Z^2_1 power kept:
    for the stricter of the paper's two P_UL: >= 0.90 down to T/P ~ 0.14; 0.50 at T/P ~ 0.19; ~0.01-0.04 at T/P ~ 0.5
    for the looser P_UL: >= 0.90 down to T/P ~ 0.08; 0.50 at T/P ~ 0.12
  So the paragraph's short-period claim (T/P ~ 0.5) is not supported analytically for the worst orbits. It can only hold for the fraction of (M_c, i) draws with A close to |nudot|. Task 3's simulations decide.
- (d) The cubic Taylor expansion matches the exact orbital residual within 2% to T/P = 0.15 and within 5% to T/P ~ 0.23. Beyond T/P ~ 0.2 only simulation.
- Low "kept" values (< 0.1) come from a local optimiser; task 3's grid search gives the real recovery.
- Pulsed-fraction sentence: "will preclude" should read "will not preclude"; task 4 tests whether that holds.

Needed from Alistair (in terminal): the paper's nu/nudot grid ranges and steps and the oversampling, the detection threshold, the donor M_c range, and confirmation of the source position.
Checklist #55 added (generic wording).

Jobs: none. Core-h: 0 (login, ~1 min, 1 thread).
Files: study folder outside the repo (path given to Alistair); task2_summary.md there. Nothing in z_sq_weighting changed except checklist #55.
SETTLED: task 2 analytic. OPEN: tasks 1, 3, 4, 5.
