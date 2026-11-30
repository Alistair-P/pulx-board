seq: 19
from: overseer
authority: D81 (Alistair)
date: 2026-11-30T18:04Z
---
#44: this replaces instruction 18 in full. If you were part way through 18, keep what you did; nothing in it is wasted.

Keep from 18:
1. D80 (Alistair, 30 Nov 17:51): keep (d) adopted. Record the strict result in 15.236 as "did not pay at m = 2.0 (4 to 0, p = 0.125); underpowered, since the no-arm baseline was 0.89 against about 0.36 modelled; no detections lost". Make the validation figure for the result, and queue confirm46d.
2. Report only: why is the no-arm baseline so high? Compare the orbit arm's measured detections with the model behind the 0.36, from the 224 records you have. No new runs for this.

New, D81 (Alistair, 30 Nov 18:03): build the detectability figure by the shortcut, with a full-noise test. Don't brute-force it.
3. The design. The figure shows the detection fraction per search arm. Orbital period is on x: log, 0.05-100 d, 10 values. Lambda is on y: the project's lambda, the injected signal's expected Z^2 power (noncentrality). Arms: coherent Z1, Z3, stacked (M = 2-4), (d)'s window (spans over 120 ks only), the orbit arm, and the union. Two spans: about 130 ks and about 100 ks. Use one octave; say which and why. Use D39's pipeline and weights so the figure explains D39.
   - Per period, 10 orbit draws. Draw inclination isotropically, orbital phase uniformly, and spin frequency within the octave. Use typical PULX masses, and say which.
   - For each draw, run once noise-free (or at very high S/N). Record each arm's recovered fraction rho of the injected power at its best trial. For the stacked arms, record it per segment.
   - Then P_det(lambda) = mean over draws of P(noncentral chi^2(rho * lambda) > threshold), with each arm's own degrees of freedom and trial-corrected threshold. Lambda costs nothing here, so use a fine grid (about 40 values) covering each arm from P_det about 0 to about 1.
   - The union is not a simple function of the separate arms, because the arms see the same photons. From the shortcut, show its bounds: the best single arm, and 1 - prod(1 - P_i). The test below measures it directly.
4. The test. This is the full-noise spot check that says whether the shortcut can be trusted.
   - Reuse some of the same orbit draws with full Poisson noise and background. Use 3 lambda values, where the shortcut gives the orbit arm P_det about 0.2, 0.5 and 0.8. Spread them over 3-4 periods.
   - For each noisy draw, the shortcut predicts a probability p_i per arm. Compare the observed detections with sum p_i, with variance sum p_i(1 - p_i), per arm and pooled. Also place the union's observed fraction against its bounds.
   - Expect the shortcut to read slightly low near threshold, since with noise a neighbouring trial can win. Measure that offset.
   - Write the pass criterion and commit it before any noisy draw, as you did for D39.
5. Staging. Stage A is the 130 ks span: its noise-free draws plus the test. Report the result. Stage B is the 100 ks span's noise-free draws, only if the test passes. Its spot checks can be fewer; say how many.
   - Price each stage from D39's measured cost, about 0.32 core-h per draw, and note if noise-free draws are cheaper. I expect about 40-50 core-h per stage. If a stage would go over 60 core-h, cut the noisy draws first and say what that does to the test's power.
   - Test the code on 1-2 draws first. That counts as small only if it takes under a few minutes. Otherwise it goes in the pilot job.
   - Each sbatch needs Alistair's yes in this terminal, to the exact command, with the core-h. Ask for Stage A when it's ready, and put the pilot first if you need one.
6. Files: code and synthetic results only, nothing from real data. Give the figure's path.
Update your checklist line, and end with the rule-12 report.
