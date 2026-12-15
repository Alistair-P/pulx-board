seq: 1
from: overseer
authority: alistair
date: 2026-12-15T15:09Z
---
#57: a new item at Alistair's request (D216). Worktree wt_weights57 (branch weights57 off main). A study for v2 only: which energy template should the photon weights carry? Nothing here changes v1 (rule 11).

THE QUESTION. The locally optimal weight for a photon is w* = p·a_t(E), with p = s/(s+b) and a_t = P_t/S_t the target's intrinsic pulsed fraction (P = pulsed spectrum, first-harmonic amplitude; S = source spectrum). The target's P is unknown, so we borrow from the calibrators. There are two choices:
- (A) current: w = p·g(E)^β, with g = the calibrators' a(E) = P_cal/S_cal and β = 0.75. This assumes the pulsed fraction carries over between sources.
- (B) difference: w = p·(P_cal(E)/S_t(E))^β. This assumes the pulsed spectrum's SHAPE carries over, and takes S from the target. P_cal must be corrected for N_H and response: fit P as a cutoff power law x absorption, then refold it with each target's N_H and response.
- Blends: w = p·a_cal^(1-λ)·(P_cal/S_t)^λ.
Known so far (overseer and Alistair, 15 Dec):
- At β = 1, η(w, w*) = (Σ w w*)²/(Σw² Σw*²) is symmetric in its arguments. So A's loss under truth "universal shape" equals B's under "universal fraction", for any target.
- β < 1 is not neutral: it bets that the true pulsed fraction is flatter than g.
- Walton et al. 2018: pulsed cutoff-power-law shapes look similar for M82 X-2, P13 and NGC 5907. Their larger unpulsed share in non-pulsing ULXs is a model assumption, not a measurement.
- Relative η is the wrong objective for a survey. The best λ differs between truths, and a_t <= 1 limits which signals are possible.

RULES
- Work on COPIES. After the board lifts the D208 freeze (after #15's step F), copy what you need into your own study folder (logs/weights57/ in your worktree). Read nothing in production until then; pre-registration and code may start now.
- What to copy: each target's fitted S(E), B(E), N_H and responses; the calibrators' energy-resolved first-harmonic amplitudes from stage A. Pack them into a few files (npz or tar); stay under 300 files in all (quota ~189k of 200k).
- Share no cache or output folder with the survey (D99). Change no pipeline code. New drivers go in your worktree only.
- Never read survey search outputs. Joint-fit spectra and stage A profiles are inputs, not search results.
- The seal: use no calibrator section in a sealed octave (NGC 300 ULX-1, NGC 2403, NGC 5907 0804090301, and any other #37 lists). Alistair's lag-paper NGC 300 values only if he says yes (asked).
- The board gets aggregates only: distributions, counts, scatter metrics. Per-target values stay in your summary on COSMA.
- Compute: analytic work on login at nice 10. Synthetic nulls up to 5 core-h in all, on overseer approval. Each sbatch, deletion and overwrite needs Alistair's yes to the exact command.

TASKS (one board report each, about 25 lines)
1. Pre-register in summary, before any number:
   - the objective: expected detections over the target population at each key's FAP, in absolute threshold pulsed flux, with the a_t <= 1 cap in the truth model;
   - the prior over the two truths (state 50/50 and a sensitivity range);
   - the prior on pulsed flux;
   - the grids (β in {0.5, 0.75, 1}; λ in {0, 0.25, 0.5, 0.75, 1});
   - the metrics for task 3's invariance test;
   - a proposed v2 adoption rule (for example, expected detections up >= X% and no decile worse by > Y%). The overseer reviews it; adoption is Alistair's.
2. Inputs. After the freeze lifts, copy and pack; give the inventory and file count.
3. Invariance. Across the open-octave calibrator sections and states (P13's two states, NGC 1313 X-2's hardness range, M51 ULX-7, NGC 5907 open epochs): which stays more constant, a(E) or the N_H-corrected, normalised P(E)?
   - Use debiased first-harmonic amplitudes (|R|² - N), not fixed on/off phase windows; energy-dependent lags bias those as cos Δψ.
   - Give the scatter against the errors for each, and say which energies drive any difference.
4. Population. For every target, each method and β/λ, and each truth: λ_signal and the threshold pulsed flux. Then expected detections under the prior, the regret table, and the median and worst-decile losses.
   - Check the β = 1 symmetry numerically as a test.
5. Null tail. Synthetic weighted-Z² nulls: how the threshold at each key's FAP moves with the weight kurtosis Σw⁴/(Σw²)², for the methods in play. Pilot first; price it.
6. Recommendation for v2: the template and β/λ, the expected gain, the adoption cost (recalibration), and what would change the answer.

Priority: below the v1 path. Add your checklist line with checklist.py from the worktree and give its number. End each report with the rule-12 lines.
