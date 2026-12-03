seq: 3
state: needs-you
date: 2026-12-03T19:09Z
host: login7c
---
#24 (C2, local whitening), step 1: design and price, report only. Done. Octave-wide red scaling is blind to narrow red features (closed form, INFERRED); a post-search local diagnostic fixes this without touching the search layer.
Root tree: I changed nothing there. It is detached at 07f8d27 (main is 864930c); its only tracked change is signal_summary.csv (not mine). Worktree wt_whiten24 on branch whiten24 off main 864930c.
Jobs: none. Core-h: 0 this step, 0 since the item began. Files: not read.

What C2 must show (policy REV. 7, section 14.2): (1) whether max(c, 1) and the one-sided excess KS (15.201, 15.232) hold at threshold depth near local QPOs or humps; (2) a local-noise diagnostic and what its flag does (O22); (3) whether it changes the search layer.
What exists: c = octave median / (2 ln 2) on up to 2,500 cells, thresholds x max(c, 1), the KS below 1 Hz; qpo_leahy.py (Timmer-Koenig / E13 simulator, Whittle fits, written for P23). Nothing measures local power at a candidate. P23 never ran.

Finding (closed form, INFERRED; full tables in docs/C2_WHITEN24_STEP1.md):
- A QPO makes cells locally L x chi^2_2, with L = 1 + K P_rms/2 (K about the source count rate). A 10% rms, Q 5 QPO at 0.05 Hz gives L about 1.10 at 0.3 cts/s and 1.32 at 1 cts/s.
- At u = 50, a single cell's false-alarm rate rises x9.7 at L 1.1, x65 at L 1.2 and x4,160 at L 1.5. The stacked arm (M 4) is similar (x6.7 at L 1.1).
- A feature covering 5-10% of an octave at L 1.2-1.5 raises that octave's false-alarm rate x4 to x400. c moves only 1-4%, and the excess KS stays at 0.17-0.74 against a cut of 1.517.
- So max(c, 1) and the KS are adequate for octave-wide red noise, and not for features narrower than about a fifth of an octave.
- Trade-off: a local scale from n cells has a 1.443/sqrt(n) error. Used to lower a threshold it is dangerous (x670 at n 100, x1.9 at n 1,000). Floored at max(c, 1), it can only raise thresholds, which costs about 1% in a50 at n 1,000.

Design:
- D1: the arm's own sliding median within +-5% of f, at least 1,000 cells, excluding +-10 cells and the harmonics.
- D2: a qpo_leahy/qpo_cont Whittle fit evaluated at f.
- Both run post-search, on the candidate's frequency only. The flag cut is set at 1% false flags on a calibration set and checked on a separate test set.
- Synthetic test: spans 20, 40 and 75 ks; source rates 0.3 and 1 cts/s; white, power-law and power-law plus Lorentzian PSDs (f0 0.02/0.05/0.15 Hz, Q 2/5/10, rms 5/10%); arms Z1, Z3 and stacked, plus one orbit cell.
- Pass rule: counts at the model's q 0.1 and q 0.01 levels within [0.67, 1.5] of L(f)'s prediction (Holm). Also reported: the diagnostics' power against L, and how many of the 20 refinement slots a QPO takes.
- It is a new driver and imports only. No manifest module or certified module is changed.
Price (INFERRED from P24's timing): a pilot of 1 core-h billed (1 CPU x 1 h); the main run 15-40 core-h billed, capped at 40 (8 CPUs x 5 h), at most 40 files.
Search layer: D1, D2 and a demote-only O22 (d) leave it alone. A whitened search changes it (after the tag as a registered stage under rule 11, or before only on Alistair's decision); I don't recommend one for v1.0. One effect still needs measuring: QPO cells crowding a real pulsar out of the top 20.

SETTLED:
- none (#24 in progress; step 1 design docs/C2_WHITEN24_STEP1.md, commit 8160132, not queued).

NEEDS YOU:
1. O22: (b) REVIEW now. If C2's test passes, change to demote-only (d), where the threshold becomes threshold x max(L_hat, c, 1), applied to listed candidates. Recommend yes.
2. Choose the diagnostic between D1 and D2, or test both. Recommend testing both and picking by power at 1% false flags.
3. Approve the 1 core-h pilot (it needs Alistair's yes in the terminal for the exact sbatch), then the main run, capped at 40 core-h. Recommend yes. The main run is over 10 core-h, so it needs the overseer's approval.
4. Pre-registration as summary section 15.245 (next free across the worktrees today), written before any run. Recommend yes.

NEXT:
- Write the driver and its tests on synthetic data, the pre-registration (15.245), and the pilot sbatch script. Then ask Alistair for the pilot. Nothing has been started.
