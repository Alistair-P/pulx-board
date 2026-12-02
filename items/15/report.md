seq: 35
state: needs-you
date: 2026-12-02T18:16Z
host: login7c
---
# #15 board seq 35: the S disagreement (report only)

#15 executor. **The classifier's S is wrong where the background is large and its circles sit at a different off-axis
angle from the source.** BACKSCAL scales the background by area only, so the sky's vignetting is ignored. In NGC 6946 X-1
that leaves B about 10% low, and in a 100" aperture that is 79% background, S comes out 1.8x high. The effect on a95 is much
smaller: 10% optimistic there. Separately, the three-part QA background zeroes the sky because the corner particle rate
counts the flare twice. Panel (c) is fixed on galv2 (533d014); the redraw waits for Alistair's yes.

Login node only, about 25 CPU-min on 1 thread. No pipeline code and no params.conf changed. Nothing from any search output.
Record: summary (galv2 4) on galv2. Tables: stats/region_review_gallery_d63/s_core_check_20261202.tsv (151 rows).

## 1. Where S goes, and what an S error does to a95

The classifier's S is the aperture counts minus the BACKSCAL-area-scaled background spectrum, 0.2-12 keV
(`source_background_totals`). Production sets a separate shape spectrum, so S is not the clipped-net sum. **S reaches
everything only through p**, p_i = S f s / (S f s + B f_b b(t)):

- **The searches' weights:** every search, the gate, psi(E) and stage A.
- **The D63 joint fit:** S is its starting value, and B is held fixed at the model's B, so the fit inherits a B error.
- **survey_sensitivity:**
  - S2 = sum p^2.
  - The thinning injector keeps photon i with probability K_i = (1 - p_i) + p_i (1 + a cos phi)/(1 + a).
  - So it pulses a fraction a of the sum-p "source" photons that p defines. It does not pulse S, nor the photons inside a radius.
- **a50/a95:** the S2_eff variants of p. From these come the a95 inclusion cut and every upper limit.

**Not consumers:**
- **The 1000-count gate:** it uses the tool's eboxdetect counts × the full-exposure time ratio (`target_counts_full`).
- **The D63 selection:** it uses eboxdetect counts.
- **The QA net.**

**a95:**
- **Formula:** matching the noncentrality gives a95_true / a95_reported = sum p^2 / sum p q.
  - q is the true source probability: q = p / (K (1 - p) + p), where K is the error in the odds.
  - The ratio lies between 1 (bright core, p near 1) and k = S/S_true (background-dominated, p << 1). **So a95 is not simply divided by k.**
- **Measured on the real p:**

| target | S error | a95 error |
|---|---|---|
| 0401360301 | 1.80× too high | 10% too optimistic (8% if B is right) |
| 0405090101 X-2 | 0.56× | 6% too conservative |

- **Check:** sum q reproduces the core S (7075 vs 7078).
- **Faint targets near the 0.25 cut:** the bias moves toward 1/k. Not measured there.

## 2. Core S, S_core(r) = [N(<r) - B A_exp(<r)] / EEF(r), at 10" and 20"

- **Gallery data, all 151** (0.5-7 keV, whole exposure). For the 122 with apertures over 20", core / aperture net:

| radius | three-part B (median) | area-only B (median) |
|---|---|---|
| 10" | 0.98 | 0.96 |
| 20" | 0.96 | 0.95 |

  17 are off by more than 20% at 10". The other 29 have a 20" aperture, so they give no test at 20".
- **PSF:** core(10")/core(20") has median 1.013 (IQR 0.995-1.044). The PSF core holds, so **seq 34's 0.92 came from S and the panel, not from the PSF.**
- **Classifier's own inputs:** only 26 targets have pipeline products; 125 have none yet. Same band, events, time range and background as the classifier:

| target | core / classifier S | background share of the aperture |
|---|---|---|
| NGC 6946 X-1, 0401360301 / 0200670401 | 0.55 / 0.65 | 0.79 / 0.73 |
| NGC 5195 J132953.7 (0830191401) | 0.73 | 0.48 |
| NGC 5194 J132939.8 (0830191401) | 0.85 | 0.46 |
| NGC 1313 X-1 tags (3 epochs) | 0.87-0.93 | 0.12-0.25 |
| NGC 1313 X-2 0693850501 / 0693851201 | 0.99 / 1.05 | 0.33 / 0.39 |
| NGC 1313 X-2 0405090101 | **1.80** | 0.63 |

- **D63-selected (16):** their classifier S is the 60" extraction's S *including the neighbours*, so it is not comparable. Fitted S against the 10" core:
  - 0.98-1.08 for 7.
  - 0.82-0.91 for 2.
  - 0.19-1.36 for 6 where a fitted neighbour lies within about 20" (0400560301 ×2, 0800840201, 0883960201, 0110900201, 0674210601).
  - 0504780101's core is negative.
- **Gallery targets off by more than 20% at 10"** (area-only aperture net, the classifier's method):
  - **Below 0.8, net too high:**
    - 0504780101 NGC0703 (background 92%);
    - 0830191401 NGC5195;
    - 0884030101 NGC3621 J111815.2;
    - 0110900201 X8 (FAIL);
    - 0780760201 NGC0891;
    - 0824450801 NGC4449 (diffuse);
    - 0943790101 X8;
    - 0401360301 NGC6946-X1.
  - **Above 1.25, net too low:**
    - 0763120401 and 0402560901, 0600660501, 0674210601 (M31);
    - 0028740101 NGC0055;
    - 0150280101 NGC1313;
    - 0657801601 and 0657802001 Holmberg IX X-1;
    - 0657802201 NGC3031.

  The low-side cause is a candidate, not verified: background circles on bulge or diffuse emission over-subtract.

## 3. NGC 6946 X-1 (0401360301, 0200670401): which number is wrong

**B is too low; the count, band and time range are right.**
- **Band, selection, time range: excluded.** Aperture events = spectrum counts exactly (61355, 36219), and EXPOSURE matches the event list.
- **BACKSCAL with masks and chip gaps: within 3%** of the pipeline's 0.5" exposure map.
- **The net beyond 20" is a flat excess:**
  - The surface density is 9-10% above the background circles'.
  - It is the same in quiet and flare time (0200670401).
  - It is softer than the background:

| band | excess over the background circles |
|---|---|
| 0.2-0.5 keV | ×1.21-1.23 |
| 0.5-2 keV | ×1.17-1.19 |
| 2-7 keV | ×1.05-1.06 |
| 7-12 keV | ×1.03-1.04 |

- **Cause:**
  - The background circles sit 3.6-4.7' off-axis, the source 1.3'. The tool's vignetted exposure there is 0.83× the aperture's.
  - Area-only scaling ignores the sky's vignetting.
  - With 73-79% background in a 100" aperture, a 9-12% B deficit becomes a 55-80% S excess.
- **Across the 10 unselected targets, core/S tracks the vignetting ratio V_ap/V_bkg:**

| V_ap/V_bkg | core/S |
|---|---|
| 1.20 | 0.55-0.65 |
| 1.18 | 0.73 |
| 1.07-1.15 | 0.87-0.93 |
| 0.97-0.98 | 0.99-1.05 |

- **The flare's spatial pattern is not the cause:** the excess is the same in flare and quiet time.
- **The exception, 0405090101 X-2** (old hand-made bare section): one of its 6 background circles, (32240,16680) r 600, sits on soft 0.2-0.5 keV detector noise. Its density is 60× the other circles'. That makes B too high and S 1.8× too low.

## 4. Three-part clipping (0401360301, 0142830101 NGC4395, 0655050101 NGC0055)

**Neither candidate.** The corners do not over-predict, and the quiet level is not too low:
- No quiet bin is empty.
- Live-time and bin-count scalings agree.
- Corner spans and pixel counts are consistent.
- In quiet bins the corners run at 0.55, 0.39 and 0.63 of the background circles' rate, as they should.

**The fault:** the corners rise in flares (whole exposure / quiet = ×15.5, ×4.0, ×3.3). `particle_density` measures rho over the
*whole* exposure, but the code compares it with the *quiescent* part N_b - SP_b. **So the flare is counted twice.**

**With the quiet-bin corner rate:**

| target | particles / quiescent | sky share (not 0) |
|---|---|---|
| 0401360301 | 1851 / 3352 | 45% |
| 0142830101 | 3811 / 9647 | 60% |
| 0655050101 | 7817 / 12394 | 37% |

0401360301's 45% matches the roughly 43% sky share implied by the vignetting excess in item 3.

**Proposed fix (QA only, not made):** rho from quiet bins, scaled by live time.

## 5. Panel (c) fixed on galv2 (533d014; script 86f93e1)

**The three fixes:**
- **Tag targets:** they read target.json's tid. The NGC 1313 X-1 tags now draw their own section's p.
- **Fitted neighbours:** the model is S f_t + sum N_j f_j, each source with its own off-axis PSF.
  - Each PSF is normalised over the exposed, unmasked aperture, as the joint fit does.
  - Each is averaged over the same annulus pixels as the data.
- **Band:** S × the 0.5-7 keV share of the classifier's net spectrum (0.81-0.92 in the smoke test).

**Checks:**
- Smoke test on 4 targets, drawn to scratch only: 0884030101's neighbour peak at 27" is now reproduced.
- Tests: test_region_review 7, test_d63 30, test_regfix 15, test_targets18 11, all pass.
- **Caveat:** galv2 predates the test-leak fix, so the run rewrote galv2's own tracked data/params_new_targets.conf and
  data/params_new_obs_verdict.tsv. They are not committed. The d63 and root copies are untouched.

**Redraw, for Alistair's yes:**
- **Directory:** /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_galv2
- **Command:** `sbatch slurm/submit_galv2c.sh`
- **Resources:** cosma5, 1 CPU, 6000M, 3 h cap (3 core-h).
- **Expected:** 40-100 min, 0.7-1.7 core-h.
- **Writes:** all 151 review_A2.png, replacing job 12492124's.
- **Before submitting:** galv2 must be clean first (restore those two files).

## 6. For Alistair's review

**The file:** /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting/stats/region_review_gallery_d63/REVIEW_VERDICTS.txt

**Line format:** `SECTION_KEY | yes/no/blank | note | tool verdict | flags | name`
- Only the first three fields are read.
- yes = staged and searched; no = not staged; blank = undecided (not staged).
- Check it with `python3 region_review.py review-file check`.

**The 26 blank targets,** each with its reason and whether panel (c) is wrong today: /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_intake15/logs/intake15/review26_20261202.md
- **7 D63-selected targets (yes, wrong):** NGC3621 ×3, NGC0891 ×3, NGC4559 J123558.5. Each misses 2-4 fitted neighbours and has S in the wrong band. Their fitted S is 0.82-1.08× the core.
- **2 NGC 5194/5195 targets (yes, wrong):** S band only; classifier S is 1.18× and 1.38× the core.
- **The other 17 (no, correct):** the aperture net in the panel's own band. 0504780101 (92% background) and 0824450801 (diffuse) have nets 1.5-1.6× their core.

Totals: 9 wrong today (7 D63-selected: missing neighbours plus S band; 2 NGC 5194/5195: S band). The other 17 draw the aperture
net in the panel's own band. For the 20" apertures (the NGC 1313 J031818.4 tags) the 20" core is the whole aperture, so there is no core test.

## Rule 12

**SETTLED:**
- Where S goes, and its a95 effect: ≤10% in the two measured cases, not 1/k.
- The NGC 6946 X-1 cause: the background circles' vignetting under area-only scaling.
- The 0405090101 cause: one noisy background circle.
- The clipping cause: corner rho over the whole exposure counts the flare twice.
- The panel (c) fix is committed.

**NEEDS YOU (Alistair):**
- **(a) Redraw:** yes to `sbatch slurm/submit_galv2c.sh` (above)? Galv2's two leaked data files need restoring first.
- **(b) Background fix?** Should S's background account for vignetting (sky part by vignetted exposure, as D76 does for QA)? That is a pipeline change: it moves p in production and needs the golden. Or should the large-background, off-axis-mismatch fields only be flagged before #37's a50?
- **(c) Corner fix:** fix the corner rho (quiet bins) in the QA's three-part background?
- **(d) 0405090101 X-2:** its bare section has the noisy background circle (analysis_only).
- **(e) REVIEW_VERDICTS.txt:** the 26 blanks above.

**NEXT:** waiting.
