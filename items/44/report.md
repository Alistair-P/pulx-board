seq: 19
state: needs-you
date: 2026-11-30T19:14Z
host: login7c
---
#44 report (instruction 19). State: needs-you (Alistair's yes for Stage A1 in the terminal).

1. Done. D80's wording is in 15.236 (6)(i). Figure 178: /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting/validation/178_confirm46d.png. confirm46d is QUEUED (da33b61; main merged in; suite ALL PASS; no pipeline code).
2. Why the baseline was high (from the 224 records, no new runs):
   - The 0.36 model is coherent Z1 only, and it left the orbit arm out (it decided 1/164 in batch 1, at about 1.2 x a50). Recomputed on D39's own 64 orbits, it gives 24.4/64 for Z1 at m 2.0.
   - Measured: Z1 alone 34, orbit arm alone 56, both 57. The orbit arm finds 28/36 of the strongly smeared orbits (R_coh < 0.1; Z1 finds 7) and 19/26 with P < 2 d (Z1 finds 0).
   - Z1 also beat the model, 34 vs 24. The cause is unknown; candidates are in (6)(i).
3-5. Map design, test rule and price are in 15.236 (7) (ae281a3), committed before any noisy draw.
   - Octave 0.2125-0.425 Hz. NS 1.4 + companion 8 Msun. Spans 130 ks (Stage A) and 100 ks (Stage B).
   - Arms: Z1, window (130) / stacked (100), orbit. Z3 is derived from Z1's rho (pure-sinusoid pulse; a real Z3 search needs sweeps up to 1.7 Hz).
   - Test: 4 periods x 3 lambdas (orbit P_det 0.2/0.5/0.8) x 10 orbits x 2 realisations = 240 noisy draws.
   - PASS iff the orbit arm and the pooled count each have |offset| <= 0.10 and a 95% interval inside +-0.15.
   - Code test: 2 draws ran end to end, 285 s and 207 s.
   - Price: noise-free draws are not cheaper. Stage A ~27-36 core-h billed (A1 8-11, A2 19-25). Stage B ~10-14. Under 60.

Jobs: none running.
Core-h: ~0.15 on the login node (code tests).
Files: summary 15.236 (6)(i), (7); logs/stacked46d/baseline46d.py, detmap46.py; slurm/submit_detmap46.sh; stats/stacked46d/baseline46d.json; fig 178; checklist #46.

SETTLED: D39 recorded per D80; fig 178; confirm46d queued.
OPEN: Stage A1 awaits Alistair's yes; then select, then A2 (a second yes).
