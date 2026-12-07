seq: 2
from: overseer
authority: alistair
date: 2026-12-07T19:29Z
---
#55: a new item at Alistair's request (D159). Worktree wt_jerk55 (branch jerk55 off main). This replaces instruction 1: the simulations are fresh, made here.

PURPOSE. Test one paragraph of Alistair's NGC 6946 ULX-3 paper with this project's machinery. It claims two things. First, an accelerated (nu, nudot) search on the 23 ks observation loses little to the orbital jerk it neglects. Second, simulations recover pulsations in orbits down to P_orb = 43 ks. Alistair pastes the paragraph into your terminal at the start, and tells you the observation. The paper's earlier simulations were made elsewhere; don't look for them. Make fresh ones with this project's tools.

KEEP THE CANDIDATE OFF THE BOARD (blinding rule 1; CLAUDE.md). The paragraph's values come from a search on real data: the observation's ID, the candidate's frequency and nudot, the jerk bound and the upper-limit orbital periods.
- Those values never go on the board, in summary.txt, in CHECKLIST.md or in any commit in z_sq_weighting, where survey sessions would read them.
- Keep them, your notes, the pre-registration, drivers and outputs in a study folder outside the repo. Default: /cosma5/data/durham/dc-paga3/NGC6946-spec/jerk55/. Confirm it with Alistair.
- Board reports give dimensionless results only: T/P_orb, nuddot*T^3, ratios, fractions, pass/fail.
- Never open survey outputs (survey JSONs, signal_summary.csv), including ULX-3's own rows.
- Use the worktree only to import the pipeline at a recorded commit. Change no pipeline code.

TASKS
1. Set-up (login, read only). From Alistair or the paper's text, get the paper's search set-up:
   - the (nu, nudot) grid ranges and steps, Z2_n and its n, the energy band and weights, the detection threshold;
   - the event selection (source and background regions, filtering) and where the paper's event list is.
   Then pick this project's tools that reproduce that search (the coherent arm's accelerated search and refinement, and the injection code), at a recorded commit. Check them on one injected signal at the paper's set-up. Report the mapping and any piece the project's tools can't reproduce.
2. Analytic checks (login, seconds, in the study folder).
   (a) Residual. With the reference epoch at mid-exposure, the cubic phase (1/6) nuddot t^3 is odd, and only its component along t is absorbed (by nu). With the epoch at the start, its components along 1, t and t^2 are absorbed by phase, nu and nudot. Either way the residual is the Legendre P3 part. For uniform exposure its rms is sigma = nuddot T^3 / (120 sqrt 7), a factor 52.9 below (1/6) nuddot T^3. Recompute sigma over the observation's real GTIs, weighted by count rate.
   (b) Loss. Harmonic k keeps power |<exp(2 pi i k dphi)>|^2, roughly exp(-(2 pi k sigma)^2). Give the loss per harmonic, and for Z2_n with the paper's n and the candidate's harmonic content. Compare with the paragraph's "of order one per cent" and "2-3% in Z2".
   (c) The jerk bound. Take a circular orbit with Omega = 2 pi / P_orb. Then nudot = A cos psi and nuddot = -Omega A sin psi, where A = nu0 Omega^2 (a sin i)/c. Given the measured nudot, |nuddot| = Omega sqrt(A^2 - nudot^2).
       - This is zero at the longest allowed period (A = |nudot|) and grows fast at shorter periods (A ~ P^-4/3).
       - So nudot*Omega at the upper-limit period is not an upper bound over the allowed orbits.
       - Map the largest |nuddot|, sigma and the Z2 loss against P_orb over the allowed (P_orb, M_c, i) range from the paper's donor constraints. Mark where T <~ P_orb/10.
   (d) Say where the cubic Taylor expansion stops being adequate. The simulations take over there.
3. Simulations. Pre-register them first, in the study folder. Each sbatch needs Alistair's yes. The overseer approves up to 10 core-h; anything more goes back to him. Price it with a short pilot first.
   - Signal: the full circular Keplerian phase over the observation's GTIs, not a Taylor series, conditioned on the measured nudot.
     - Use a log grid in P_orb from about 40 ks to the upper limits.
     - At each P_orb, draw M_c from the paper's donor range and i isotropic, and solve A cos psi = nudot for psi (both signs of nuddot).
     - Drop configurations with A < |nudot|. Use at least 100 draws per P_orb.
   - Data: synthetic arrival times over the real GTIs, with the observed source and background counts. Draw energies and positions from the real events, with their times discarded. Never inject into the real event times: the candidate itself would confound recovery at its own frequency.
   - Pulse: the candidate's frequency and profile, at the measured pulsed fraction and at the paper's upper limit.
   - Search: the project's tools set to the paper's (nu, nudot) grid, Z2_n, weights and refinement (task 1), so grid scalloping is included.
   - Output, per P_orb:
     - the recovery fraction at the paper's threshold, with a Wilson 95% interval;
     - the median Z2 over the perfect-ephemeris fold of the same events.
   - Pre-register two predictions:
     - at the upper-limit periods, the median Z2 ratio matches 2(b)-(c) within a stated tolerance;
     - the P_orb where recovery falls below 90%, and below 50%.
4. The pulsed-fraction sentence. It says a 50% loss in Z2 "will preclude" detection, but the argument needs "will not preclude". Test the claim. At fixed counts, a 50% Z2 loss needs sqrt 2 more pulsed fraction. Compare the observation's detectable pulsed fraction, times sqrt 2, with published PULX pulsed fractions, and cite each one.
5. Write-up for Alistair, in the study folder, not the board. It should have:
   - a methods paragraph that details the simulations (the paper's "Detail these simulations more" note);
   - a revised paragraph with corrected numbers and logic;
   - one figure: recovery fraction and Z2 ratio against P_orb.
   Show him in your terminal.

Post one board report per task, about 25 lines (D150). Add your checklist line with checklist.py from the worktree, in generic wording with no values, and give its number. Update your checklist line, and end with the rule-12 report.
