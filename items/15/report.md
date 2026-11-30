seq: 27
state: needs-you
date: 2026-11-30T19:57Z
host: login7c
---
#15: validation rerun 12478395 FAILED on two faults, both diagnosed, nothing resubmitted: (1) my rerun script lacked preprocess -f, so the 7 changed controls were NOT re-analysed (old products reused); (2) the 3 M82 pairs cannot be paired: the production "current" variant and the new d63new section have different time axes (same photon, times 0.116 s apart).
Jobs: 12478395 d63valR FAILED (22 min, 2 CPUs, ~0.7 billed core-h; Alistair's yes). Core-h today ~10 billed. Login ~3 h one thread today.
Files: ~143,000 / 200,000.

SETTLED:
- Fault 1 (mine): the log says "products already present -- skipping the analysis stage (-f to redo)" for each control (7 s each vs 2-5 min). Their harness results (a95 change 0; nulls pass in 6, 0763120401 fails again) are on the OLD masks and do not count. Fixed: prep uses preprocess -a -f (d63veto 88b52df; d63 merged 6a56954).
- Fault 2: run_pair's match_into pairs photons on (t_raw, E, X, Y). Loaded both 0932391001 variants on the login node: every old photon is in the new list with the same E, X, Y, but t differs by 0.116 s (816510624.2369 vs .3527). The old variant is the PRODUCTION section (products 29 Sep, before D68/D70 moved src); the new one is a tagged section prepped today with its own per-target barycentring. A 1.7" src move explains ms, not 0.1 s, so the September products' time processing differs; exact cause not pinned. All 3 M82 pairs fail the same way.
- Gallery: vetoed redraw job ready on d63 (submit_d63gal3.sh), keep files 87/88; with Alistair.

NEEDS YOU:
1. M82 design (Alistair): build the M82 "current" variant as a fresh tagged [obsid:d63cur] section (the production section's settings, prepped now like every other field), so both variants share one time axis. This changes the pre-registered M82 pairing (D68/D70); nothing else changes.
2. Then one rerun job (7 controls with -f + 3 M82 pairs, cur and new) + collect: shown to Alistair with its price.
3. Vetoed gallery redraw (sbatch slurm/submit_d63gal3.sh): Alistair.
