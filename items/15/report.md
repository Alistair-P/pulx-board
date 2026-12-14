seq: 74
state: needs-you
date: 2026-12-14T08:11Z
host: login7c
---
#15 seq 74 -- queued, golden prediction REGISTERED, switch plan DRAFTED (login only, nothing submitted). NEEDS-YOU: switch route B.
1. QUEUE: rmk (31e3438) and rmk-m51 (67a4dea; now CONTAINS rmk, so merge rmk first). Both in the round with z3row 15f5c49. Neither changes a manifest module. The orbit accept list must add pipeline_config.py, radial_weighting.py and run_template_pipeline.py.
2. PREDICTION (15.229 (62x); prediction_rmk_v3.json sha256 9037c0aa; rules (a)-(f)), on the 7 real golden inputs, old vs re-made photons:
   - fast slots, model N_eff ratios: 0.984-1.022. Fold ratios on the real photons: 0.974-1.005.
   - window: 1.006. orbit: 0.990 and 1.006; m82 is not re-made, predicted bit-identical.
   - The (62a) model misses its own unshared-photon band (3 sigma_R, 0.5-1%) in 2 of 4 fast slots, at +3.4 and -3.0 sigma: the model's own error is about 2-3%.
   - So, per (62a), the model is recorded but not judged. Rule (b) = the D109/D127 form: the golden's refined Z1^2 ratio must be within 1% of the fold ratio.
   - Template vs regions: the fast real slots (--real-7oct) and the orbit slots pin their templates, so only the regions move them. Only the window slot reads the live template.npz. The template alone moves N_eff by +0.03% to +0.19%.
3. TWO FINDINGS (measured):
   - P32: tagged re-made products are barycentred at the target, dir/ at RA_OBJ. TIME differs by 0.1-91 ms; the drift is < 1e-4 cycles, so the ephemeris triples are unaffected. But a bare-section preprocess -a cannot reproduce the validated files.
   - 16 (not 18) of the 57 chosen background spectra stop at DSS component 99. 3 of them are golden slots (0791010101, 0824320201, 0824320601): after the rebuild, those 3 predictions are re-run (v4) before the golden.
4. PLAN ((62x)(3), A-J; each step Alistair's yes; no job during B-F):
   - A. trial merge.
   - B. route: B1 install the validated products into dir/ (recommended), B2 re-point production to the tagged sections, B3 rebuild the bare sections.
   - C. archive dir/ products: <= 1 core-h.
   - D. rebuild the 16 at-99 spectra with the fix: 2-4 core-h.
   - E. install. F. template switch, before the golden.
   - G. combined golden: ~28 core-h, caps 45.
   - H. z3row ADOPTED line. I. full orbit re-freeze, pinned template kept: ~0.2 core-h.
   - J. merge, then red-noise, a50 and re-stamp once.
   - Total ~31-36 core-h (caps ~55).
   - Sent to the merge session 14 Dec; its answer goes into (62y).
Files: 181,500 / 200,000 (lfs quota, now).
NEEDS: Alistair, route B1/B2/B3. Merge session, agreement on the order.
