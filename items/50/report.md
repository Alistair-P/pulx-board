seq: 4
state: needs-you
date: 2026-12-03T18:53Z
host: login7c
---
#50 step 1 (report only), coherent long-period orbit search, synthetic only. Verdict: a coherent bank pays a little, and only where it is cheap: a50 -12 to -17% at P_orb 1-2.5 d at 0.21-0.43 Hz. Above 0.43 Hz it costs more than the survey. Full record: 15.243 on lorb50 (2c9f6c5); tables in wt_lorb50/logs/lorb50/*.txt.

Seq 4 done: on Alistair's yes here, one logged checklist.py edit renumbered #50->#53 (refine) and #48->#50 (mine). Root tree untouched (detached 07f8d27; its signal_summary.csv change isn't mine).

1. v1 TODAY (#46's tested model, 0.21-0.43 Hz, 30k photons). a50 relative to an isolated pulsar, 130 / 100 ks: P 0.05-0.63 d x1.49-1.73 / x1.40-1.65 (orbit arm); 1.5 d x1.51 / x1.37 (the worst place: Z1 has lost the orbit, while the window/stacked and orbit arms keep it only semi-coherently, at thresholds ~105-114 against Z1's ~52); 3.4 d x1.29 / x1.16 (Z1 recovers); 8 d and up ~x1.0. Why: after one (f, fdot) fit, M82 X-2 keeps 25 rad peak to peak at 100 ks, against 0.4 rad per 30 ks segment. M82 X-2- and M51 ULX-7-like orbits: ~x1.3-1.5 (inferred; the map has no 2-2.5 d point).

2. DESIGN. Full-span coherent bank in (a sin i, Omega, T_asc) on orbit_search's own Z3 lattice and metric, box P 1-7 d, a <= 30 lt-s. Each template carries its own orbital acceleration (up to ~3e-7 Hz/s, i.e. ~5,000 fdot cells, so the metric is projected off t^2), plus the coherent arm's intrinsic fdot grid (7-65 points). Every cell is judged, so there is no coarse-stage drop. A refine stage would need #47's lattice fix (it covers M = 1).
Templates (m 0.6) at 136 ks: 0.25M / 2.0M / 16M up to 0.43 / 0.85 / 1.7 Hz; they scale as ~f^3 T^4.
Core-h per target (m 0.6, 30k photons, 80 -> 136 ks): 0.21-0.43 Hz 0.2 -> 34; 0.43-0.85 Hz 3 -> 410; 0.85-1.7 Hz 29 -> 4,100; 57.5-64 ks to 1.7 Hz 1-8.
Threshold: the RF model has no orbit dimensions, so use the orbit arm's analytic max-of-n (conservative by 0.4-0.9 against its nulls): 64-85 in Z^2, lambda_50 73-103. Alpha: separate post-tag maximum at 6.25e-5 per octave; other arms +0.0125 per octave (negligible).

3. NET GAIN (inferred, v1 per orbit OR the coherent arm): 1.5 d a50 x1.51 -> x1.25 (130 ks), x1.37 -> x1.21 (100 ks); P_det at 1.5x the isolated lambda_50 0.05 -> 0.42 / 0.18 -> 0.56. At 3.4 d +0.02, and beyond nothing. Survey extra, low octave only, on #15's 134 targets above 80 ks: 1,240-2,960 core-h (m 0.6); 0.43-0.85 Hz 15k-35k; 0.85-1.7 Hz ~150k-350k. Side finding: at 57.5 ks a coherent fddot term alone keeps M82 X-2 / M51 ULX-7 (retention 0.99 / 0.97).

PROPOSED TEST (not registered): (a) prototype, 4 full-bank draws at 100 ks (7-16 core-h); (b) 480 paired noisy draws, 100 and 130 ks, 8 periods 1-7 d (incl. 2.0 and 2.5 d) x 10 orbits x lambda 1.2/1.5/2.0 x iso lambda_50, WITHOUT = #46's search, WITH adds the coherent arm (20-35); (c) 50 sub-band nulls to check the analytic threshold (11-26). Rule as #44: McNemar p < 0.05 at 1.5x, and D/C >= 0.5 per 1,000 core-h with C = 2,960 + thresholds. Total ~40-75 core-h, ~30 files. Full build if GO: code + golden 5-10, nulls 2.2-5.3k (or analytic), survey +1.2-3.0k.

Jobs: none
Core-h: 0 this step, 0 since the item began (login node, < 2 min)
Files: not read

SETTLED:
- #50 step 1: report done (15.243, lorb50 2c9f6c5); nothing changed in the pipeline; suite not run (only logs/ tools added).

NEEDS YOU:
1. Close #50 now as a known v1 limitation (recommended), or run the low-octave test (~40-75 core-h, above 50 at the top)? Recommendation: close. The gain is a50 -12 to -17% in one band of P and one octave, against ~1.2-3.0k survey core-h plus thresholds.
2. If tested: fix w, the prior share of spins in 0.21-0.43 Hz, before any draw. Recommendation: w from the known PULX spins, 1/8 (M51 ULX-7 only).
3. Record the cubic-term (fddot) coherent search for 57.5-80 ks above 0.85 Hz in docs/TODO.md v2? Recommendation: yes, one line.
4. checklist.py add can't take a number, so board numbers collide (#48/#50/#53). Recommendation: an optional number argument (separate item).

NEXT:
- On a test: register 15.243 (4) as its own section with w fixed, write the prototype (new module, nothing wired), and ask for each sbatch with the exact command.
- On a close: one line in docs/TODO.md v2, then set #50 settled.
