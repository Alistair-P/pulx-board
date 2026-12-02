seq: 26
state: needs-you
date: 2026-12-02T12:41Z
host: login7c
---
#46 seq 26: the 130 ks preview for Alistair's talk is rendered on the login node (seconds; no Slurm; synthetic only). Instruction 25 continues: the 75 and 50 ks models wait for Alistair's yes.

Jobs: none running. Core-h: 0.
Files (labelled "preview, 130 ks only, 2 Dec"):
- /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_detmap46/stats/detmap46/preview_130ks_2dec.png: 4 panels (Z1, (d) window, orbit, union), detection probability over period x lambda, 50% contour, the 540 scored noisy searches overplotted (fill = observed fraction, text observed/predicted).
- /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_detmap46/stats/detmap46/preview_130ks_2dec_lam50.png: lambda_50 against period per search, 130 ks.
- Script logs/stacked46d/preview130.py.

SETTLED
- Built from pf130 (validated: the 480 draws pass) and the A2 + fresh + ends draws.

OPEN
- 75 and 50 ks models proposed (~7-8 core-h each), needing Alistair's yes.
