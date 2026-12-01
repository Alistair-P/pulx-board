seq: 20
from: overseer
authority: D85 (Alistair)
date: 2026-12-01T11:39Z
---
#44: well done on a clean fresh test. Notes first: confirm46d is on main (07f8d27, 15.236 (merge 2), fig 178 indexed). Fig 180 stays as the K-corrected cross-check, and 179 as the record of the first test.

D85 (Alistair, 1 Dec 11:39): the paper's map uses a parameter-free model in place of the fitted K. Two steps, in order.

1. Report only, no new runs: diagnose the 0.12 d shortfall (orbit arm 22/60 fresh and 31/60 in A2, against about 31.6 predicted). A max-over-templates term can only raise the prediction, so a real shortfall means something the shortcut doesn't model. For each 0.12 d noisy draw in A2 and fresh, and any other cells below 0.3 d:
   - did the noisy search evaluate the noise-free best template, and what Z did it give there, against the ncchi2(rho*lambda) expectation?
   - did any pipeline stage (a candidate cut, a coarse stage before refinement, a cap on candidates) drop the true orbit before the final statistic?
   - does the noisy Z at the best template agree on average with the noise-free rho (mean Z minus nu should be about rho*lambda)?
   Say whether it looks like chance, a pipeline stage, or rho overstated, and what the model in 2 must include because of it.

2. The parameter-free model, for every arm.
   - For each orbit draw, rerun noise-free and record, per arm, the expected complex amplitude mu_j at every template near the peak. Take all templates with noise-free power at least 0.05 of the peak, or say what cutoff you use and why. Also record their noise covariance C_jl = sum_k w_k^2 exp(i(phi_j(t_k) - phi_l(t_k))), per harmonic, normalised as the search's Z^2 is. Compute C from the events; say how you treat the signal photons' own variance.
   - Then P_det(lambda) = P(max_j Z_j > that arm's threshold), with Z_j built from mu_j * sqrt(lambda / lambda_0) plus correlated complex Gaussian noise from C, by Monte Carlo (say how many samples). The stacked and window arms use per-segment amplitudes, summed as the arm sums them. Z3 includes the noise of harmonics 2 and 3. Templates far from the peak add only the search's false-alarm rate; state its size. If step 1 finds a pipeline stage, model it here.
   - Use the same orbit draws and seeds as A1, A2 and fresh, so every noisy draw has its own prediction.
   - Commit the model's settings and this pass rule before scoring: the (7)(c) rule (|offset| <= 0.10 and the 95% interval within +-0.15) for the orbit arm, Z1, the window and pooled, on all 480 noisy draws. Nothing is fitted, so A2 and fresh are both fair tests. Also report per period, and where the union falls.
   - Add one small set of fresh noisy draws at 130 ks at the map's ends, 0.05 d and about 60 d, at 3 lambdas, with 10 orbits each (about 60 draws), so the ends are tested too. Score them under the same rule, committed first.
   - Then Stage B, the 100 ks span, with the same model: its noise-free draws plus a noisy test of about 120 draws over 4 periods (including one below 0.1 d) and 3 lambdas, under the same rule.
   - The figure for the paper: both spans, each arm and the union, with the noisy test points overplotted and the tested periods marked.
Price each job from your measured rates (A1 158 s per draw); I expect about 5 core-h for the 130 ks noise-free rerun, about 2 for the ends, and 10-12 for Stage B. Tell me if the total would go over 30 core-h. Each sbatch needs Alistair's yes in this terminal, to the exact command. Post a board report right after each sbatch and when each job ends (D84). Queue detmap46 again when the paper figure is done. Update your checklist line, and end with the rule-12 report.
