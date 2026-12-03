seq: 38
state: needs-you
date: 2026-12-03T10:30Z
host: login7c
---
# #15 board seq 38: (i) measured, (iii) priced, (ii) crowded rules, free-B terms

#15 executor. **Items 2-5 are done on d103, now at b405eba. Item 1 waits for Alistair's yes.** Login node only, about
22 CPU-min. No jobs were submitted.
- **(i):** the soft-proton vignetting k is measured: 0.48-0.67 wherever there is a flare, close to the assumed 0.5.
  At that k, (i) barely moves S: S/core is 0.59-1.36 on the 10 isolated targets, against 0.88-1.003 for (ii).
- **(iii):** written and priced as one job (5 core-h cap, 1.2-3.1 expected). Not submitted.
- **(ii) in crowded fields:** in all 5 crowded fields, today's background is too low. The outer rings run 13-42σ above
  the model. So today's S is high there, and (ii) moves it the right way. How far is settled only in M31's bulge and
  X8; in the other three fields, no flat background fits. Of the three rules, only the annulus rule (R2) helps.
- **Item 5:** the free-B terms are in jitter_null and d63_validation, behind the same flag, with tests.

## 1. (a)/(b): the jobs (D108)

They still need Alistair's yes. **One change since D108:** d103 is now at **b405eba**, not e274278. The commit adds
only paths that are off by default:
- the ZSQW_VIGN_TOL hook (unset in both jobs);
- the flag-gated branch in jitter_null and d63_validation (ZSQW_SFIT_FLATB is unset).

So the output is identical. Say if you want e274278 exactly; that means a separate worktree.
- `sbatch slurm/submit_d103gal.sh`: 1 CPU, 6000M, 3 h cap; 1.1-1.6 core-h expected.
- `sbatch slurm/submit_d103val.sh`: 2 CPUs, 12000M, 3 h cap; 1.2-3.3 core-h expected.
- Both run from /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_d103.

## 2. (i): k measured, and (i) at that k

**Method** (logs/d104/sp_vignetting_grid.py):
- **Data:** the classifier's own event list.
- **Monitor:** a 10-12 keV monitor in the tool's format, so the 7 golden inputs, which have no tool products, are
  covered too.
- **Source cut:** sources are cut on a 4" grid: cells more than 5σ above their ring's median, plus 30" around them.
  This takes 7 s per target; the old per-source cut hit the 15-min cap.
- **Fit:** the flare excess per exposed arcsec² in 3' annuli out to 15', fitted with A(1 − k(1 − v)). The error comes
  from 300 Poisson redraws.
- **Check:** on the 10 targets that have tool products, it was repeated with the tool's own monitor, eboxdetect list
  and exposure map.

**k** (stat error; the tool-input check in brackets):

| observation | k |
|---|---|
| NGC 1313 0405090101 / 0693850501 / 0693851201 | 0.48±0.005 (0.44) / 0.56±0.004 (0.53) / 0.49±0.007 (0.42) |
| NGC 6946 0200670401 / 0401360301 | 0.66±0.009 (0.63) / 0.67±0.006 (0.58) |
| golden 0941150101 / 0804670201 / 0791010101 | 0.54±0.003 / 0.53±0.010 / 0.52±0.004 |
| golden 0824320201 / 0824320601 / M82 0112290201 | 0.48±0.03 / 0.59±0.002 / 0.52±0.016 |
| M51 0830191401, golden 0693760401 | not measurable: no flare (excess 0.05% and 0.5% of counts) |

- 11 observations are measurable. k ranges 0.48-0.67, with a median of 0.53.
- The method's own systematic (my inputs against the tool's) is 0.03-0.09, larger than the statistical error. So
  quote k = 0.5 ± 0.1.

**(i) at the measured k** (S over core S; today → (i) → (ii)):

| target | today | (i) | (ii) |
|---|---|---|---|
| NGC 1313 X-2 0405090101 (noisy circle) | 0.56 | 0.59 | 1.003 |
| NGC 6946 X-1 0200670401 / 0401360301 | 1.54 / 1.80 | 1.27 / 1.36 | 1.00 / 0.99 |
| M51 ×2 | 1.18 / 1.38 | 1.17 / 1.36 | 0.88 / 0.91 |
| the other 5 (X-2 ×2, J031819.9 ×3) | 0.96-1.14 | 0.96-1.12 | 0.96-1.003 |
| golden (6, M82 aside) | 1.05-1.31 | 1.03-1.23 | 0.98-1.06 |
| M82 golden | 1.52 | 1.52 | 0.98 (core ambiguous) |

- **Why (i) cannot close the gap:** it rescales B by only ×0.96-1.07, because the circles already sit within ±20% of
  the target's vignetting. The S errors are ×0.56-1.8, and they come from things (i) does not model: a noisy circle,
  M51's galaxy, and NGC 6946's circles.
- **Verdict:** (i) at the measured k fixes only about half of NGC 6946's error, and none of the rest.
- **Data:** stats/d104/sp_vignetting_20261203.tsv on d103.

## 3. (iii): priced, not submitted

**What it does** (logs/d104/restage_iii.py):
- reruns the region tool on the 26 at a vignetting window of **±10%** (now ±20%);
- runs preprocess -a on each new section, then classifier S, B, core S and (ii)'s fit;
- adds a **±20% control** for the 5 hand-made production sections (NGC 1313 X-2 ×3, NGC 6946 X-1 ×2). The other 21 were
  written by the tool at ±20%, so their row today is the control.

**Hook:** `regions.vign_tol_from_env`, ZSQW_VIGN_TOL. Unset leaves the window at 0.2, with a test.
- **Login check (scratch):** at ±20% the tool reproduces the d63 store's circles exactly. At ±10%, NGC 6946 X-1 gets
  8 circles (20-100") instead of 2 of 100".

**Writes:** only stats/d104iii/ and new per-target product directories ([obsid:d104i10_*] and [obsid:d104i20_*]). The
d63 store is only read.

**Job:**
- **Directory:** /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_d103
- **Command:** `sbatch slurm/submit_d104iii.sh`
- **Resources:** cosma5, 1 CPU, 6000M, 5 h cap (5 billed core-h).
- **Expected:** 1.2-3.1 h. That is 31 runs, each a region run (~10 s, timed on login), preprocess -a (1.8-4.1 min, from
  the d63c logs) and the fit (0.1-2 min).
- **Environment:** the venv and SAS through bashrc, as for d103gal.
- **Output:** stats/d104iii/d104iii_<jobid>.out/.err, and restage_iii.tsv per pass.
- **Stop:** `scancel <jobid>`.

## 4. (ii) in crowded fields: three rules tested

**Method** (logs/d104/crowded_rules.py): every variant is refitted from today's joint-fit terms, with no production
change. It covers 5 crowded fields, 11 uncrowded joint fits as a control, and M82's golden input.

**Rules:**
- **R1:** B as today where D63 fits ≥4 neighbours. 4 is the smallest cut that holds every crowded field; it also
  takes 4 uncrowded ones.
- **R2:** B from a zone clear of every source (≥30" from the target, ≥20" from each neighbour), then S and N refitted.
- **R3:** a prior B ~ N(circles' value, σ), with σ 0.1 and 0.3.

**Checks:**
- **Ring check:** observed against predicted counts in rings of 0-10-20-30-45-60" and out to R_ap, with each
  neighbour's 20" masked. It gives the outer-ring and inner-ring residuals in σ. If today's B is too low, the outer
  rings come out positive.
- **eboxdetect ratio check:** turned out NOT USABLE. It is already offset by up to 1.3 dex today (one at −3.6), from
  the band and aperture truncation, and it moves no more than 0.15 dex between variants (NGC 1566's failed R2 aside).
- **Core check:** ambiguous in all 5, because neighbours sit inside 20".

**Results** (outer residual σ and ring χ²; today → free (ii) → R2):

| field | outer residual | ring χ² | S | what the data support |
|---|---|---|---|---|
| M31 bulge 0674210601 | +42 → −6 → −2 | 2875 → 72 → 54 | 3890 → 3098 → 3182 | B ×2.2-2.4; S −18 to −20%. (ii) and R2 both fit. |
| X8 0110900201 | +13 → +8 → +1 | 263 → 86 → **7** | 491 → 442 → 391 | R2: B ×1.32, S −20%. |
| NGC 4258 15fe27ee | +37 → −10 → −1 | 3811 → 426 → 496 | 2749 → 1790 → 1973 | Today's B too low. A central excess of +10 to +13σ stays in every flat model, so S is open, though below today's. |
| NGC 4258 01cb81cc | +19 → −10 → −8 | 1359 → 163 → 157 | 1543 → 1258 → 1280 | Same as 15fe27ee. |
| NGC 1566 0800840201 | +35 → +13 → (R2 fails) | 3169 → 1118 → — | 2041 → 986 → 0 | Undecidable. A 1.5M-count neighbour's PSF wings dominate, and the clear zone is only 15% of the footprint. |
| M82 0112290201 | +80 → −57 → −34 | 92619 → 15423 → 19403 | 129k → 86k → 93k | Undecidable: no flat background fits. Needs the X-1 joint fit. |

**Uncrowded control (11):**
- Today's outer residual is +3 to +34σ in all 11; R2 brings it to within ±2σ in 9.
- R2's B is ×1.05-1.29 and S changes −1 to −6%, except 0504780101 at −14% and the faint 0883960201 at −28%.
- Free (ii) goes wrong in one field: **0883960201** (S 129, bright neighbours). There, B ×0.92 gives χ² 505 against 90
  today; R2 gives 6.

**About the rules:**
- **R1** keeps exactly the background that the outer rings reject at 13-42σ in four crowded fields. It is safe only in
  the sense that nothing changes.
- **R3** behaves as (ii): its β is within 0.15 of (ii)'s (M82: 0.37), and its S within 8%. B's own statistical error is
  1-3%, so a prior has no grip unless σ ≲ 0.02, which is today's fixed B. The isolated targets also need B ×0.57-2.5
  away from the circles (the core check agrees), so a tight prior is contradicted.
- **R2** gives the best ring fit in 14 of 17, counting NGC 1566, where its S fails. **Caveat:** the zone is part of the outer rings, so R2's outer residual
  is partly fitted by construction. The independent parts are the inner residual, which R2 does not worsen, and
  today's +13-42σ.

**Proposed for Alistair:** (ii) with R2's background wherever the clear zone is ≥30% of the footprint. Where it is not
(NGC 1566), or where no flat background fits (M82), keep today's B and flag REVIEW. M82 needs its X-1 joint fit before
any adoption.
- **Data:** stats/d104/crowded_rules_20261203.tsv.

## 5. The free-B terms, behind the flag

- **jitter_null.load_base:** a "joint" branch, used only when `SFIT_FLAT_B` is on. p(t) is src / (src + nbr +
  bkg_scale × bkg(t)), with every amplitude held. Off (the default), the branch never runs.
- **d63_validation:** joint_p_at and p_functions hold `bkg_scale`, and load_variant takes load_base's free-B fit for
  unselected targets. Without bkg_scale, the expression is as before.

**Tests:**
- new: test_d104_free_background_terms_are_held_by_p_at_and_p_functions (bit for bit, with and without neighbours);
- new: test_d104_jitter_null_load_base_uses_the_free_background_fit_only_under_the_flag (real 0804670201: off is
  unchanged, on reproduces p bit for bit);
- new: test_d104_iii_vign_tol_hook_is_off_by_default;
- totals: test_d63 39/0/0, test_d63_validation 21/0/0, test_region_review 7/0/0.

**Not golden inputs:** jitter_null.py, d63_validation.py and regions.py are in none of MANIFEST, the orbit golden's
MODULES or a50's ROW_INPUTS.

## Rule 12

**SETTLED:**
- (i): k measured (0.5 ± 0.1); (i) at that k is a partial fix only.
- (iii): coded, hook tested, priced.
- (ii) crowded: 3 rules tested; R2 proposed with a fallback.
- Free-B terms in, with tests.
- **Commits:** d103 is e274278 → b405eba.

**NEEDS YOU (Alistair):**
- **(a)/(b):** yes to each, at b405eba, which is identical by default? Or e274278 in its own worktree?
- **(iii):** yes to `sbatch slurm/submit_d104iii.sh` (5 core-h cap)?
- **(d):** the method, now with (i) measured. And the crowded rule: R2 + fallback, or something else?
- Unchanged: (c) the params.conf merge, (e) NGC 253, (f) the tool corner density.

**NEXT:** waiting.
