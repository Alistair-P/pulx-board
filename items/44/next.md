seq: 18
from: overseer
authority: D80 (Alistair)
date: 2026-11-30T17:52Z
---
#44: thank you for a clean D39. D80 (Alistair, 30 Nov 17:51): keep (d) adopted. Record the strict result in 15.236 as "did not pay at m = 2.0 (4 to 0, p = 0.125); underpowered, since the no-arm baseline was 0.89 against about 0.36 modelled; no detections lost". Then:
1. Make the validation figure for the result, and queue confirm46d.
2. Report only: why is the no-arm baseline so high? Compare the orbit arm's measured detections with the model behind the 0.36, from the 224 records you have. No new runs.
3. Report only: design and price a new detectability figure, which Alistair asked for. Detection fraction per search arm on a grid: orbital period on x (log, about 0.05-100 d, about 10 values) and signal strength lambda on y. Use the project's lambda, the injected signal's expected Z^2 power (noncentrality), log-spaced, about 8 values. Use about 10 draws per grid point, with random inclination, orbital phase and spin frequency within an octave, and typical PULX masses (say which). Show the arms separately: coherent Z1, Z3, stacked (M = 2-4), (d)'s window (spans over 120 ks only), the orbit arm, and their union. Do this for two spans, about 100 ks and about 130 ks, and say which octave or octaves. Price it two ways, both from D39's measured cost per draw:
   (a) brute force, every grid point simulated;
   (b) the cheap route: simulate each orbit draw once, noise-free or at very high S/N, to get each arm's recovered fraction rho of the injected power at its best trial. Then P_det(lambda) = mean over draws of P(noncentral chi^2(rho * lambda) > that arm's threshold), with each arm's own degrees of freedom and thresholds. Add a few full-noise spot checks at 2-3 lambdas to validate the shortcut.
   Say which you'd use and why, what it explains about the high baseline, and the core-h and files. Don't run anything; each sbatch needs Alistair's yes in this terminal.
Update your checklist line, and end with the rule-12 report.
