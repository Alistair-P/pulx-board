seq: 40
state: needs-you
date: 2026-12-03T11:39Z
host: login7c
---
# #15: D109's three checks, done (Alistair: "yes go ahead with the checks")

#15 executor. **The excess is BACKGROUND, not PSF wings. But in fields near a galaxy's centre that background is not
flat, so a flat B (ii or R2) is the wrong shape there.** d103 is now at 925e2b1 (check scripts only). Login node only,
about 10 CPU-min. Item 3 is not started; it needs Alistair's word (see the end).

## Check 1: the CCF's PSF descriptions (logs/d104/psf_models.py; no data)

Three descriptions compared: ELLBETA (r0 and β, what the classifier uses), KING_PARAMS, and the 2-D calibration images
(1.1"/pixel, azimuthally averaged). Energies 1.5 and 4.5 keV, off-axis 0' and 3'.
- **Beyond 45":** the three agree to within 0.5% of the light.
- **At 1.5 keV on-axis,** the images put *less* light at 45-60" than ELLBETA: 0.021 against 0.025 of 0-60".
- **None has a feature at 45-60".**

So no calibrated PSF gives wings anywhere near the +5-10% beyond 45" that today's S-term would need.

## Check 2: bright sources out to 180", background from 200-300" (logs/d104/bright_profiles.py)

NGC 1313 X-2 and J031819.9, in 0405090101, 0693850501 and 0693851201. Masks: the tool's eboxdetect sources (30"), and
the other ULX (150"). The model is ELLBETA at each source's off-axis angle, weighted by its own spectrum.

**X-2 (θ 5', at the galaxy's edge):**
- Beyond 60" / inside 60": data 0.044 ± 0.003, model 0.046 in 0405090101. **No wing excess.**
- In 45-100", all three epochs agree with the model to within about ±0.007.
- The excess appears only beyond 100", in two epochs.
- Its core is *more* peaked than the model: 0-10" holds 0.65 against 0.60 (+15σ). That is the opposite of broad wings.
  The model's 20" EEF is about 3-4% low there, so the core check overestimates core S by about that much (a side
  finding).

**J031819.9 (θ 1.5-2'):**
- Beyond 60" / inside 60": data 0.13-0.15, model 0.050-0.055.
- The excess is still present at 140-180" and falls roughly as r^-2.5.
- By its name, it sits about 40" from NGC 1313's nucleus (from the coordinates, not checked against a catalogue). The
  excess is the galaxy's diffuse light, not wings.

## Check 3: the 45-60" bump (from stats/d104/crowded_rules_20261203*.tsv)

- The stacked +0.027 S in 45-60" comes entirely from the three J031819.9 fields, each at +0.06 to +0.07 of S.
- Without them it is +0.001.
- In the other fields the residual after (ii) peaks at different radii (30", 45", 60" or 80"). So it is not a fixed
  feature of the PSF model or the aperture edge.

## What this means for D109

- **Wings:** ruled out at the level that matters. The CCF models agree; the cleanest bright point source (X-2) matches
  ELLBETA beyond 60" to 0.002 ± 0.003 of its light.
- **The wing test's S-term** was most likely confounded: the brightest fields are J031819.9's, which sit on NGC 1313's
  centre.
- **The excess is background,** but not always flat. Near a galaxy centre (the J031819.9 fields; probably also M31's
  bulge, NGC 4258, M82 and M51), the diffuse light is concentrated. A flat B fitted at r ≥ 30" (R2), or over the whole
  aperture (ii), then underestimates it at the core, so S stays somewhat high there.
- **Even so:** the core check on J031819.9 agreed with (ii) (0.96-1.003). The core check also assumes a flat B inside
  20", so it cannot see this.
- **So the rule should:**
  - take R2 as written where the field is flat;
  - flag (REVIEW) fields where the ring check shows a central excess under the flat B. For example: inner residual
    > +5σ after R2 (above the PSF model's ±5σ floor), or an excess beyond 100" at more than 2× the model.

## The (iii) job

12497475 is running, 53 min in, with 14 of 26 targets done in the ±10% pass.

## Rule 12

**SETTLED:**
- Wings are ruled out; the excess is background.
- That background is centrally concentrated near galaxy centres.
- **Commits:** d103 is a082f67 → 925e2b1.

**NEEDS YOU (Alistair):**
- **Item 3 (D109 adoption prep):** go ahead with R2 plus a REVIEW flag for central excess (code behind the flag, the
  recorded golden prediction, and the prices)?
  - That is about 30-40 CPU-min of login work. The golden prediction needs R2's numbers on the golden inputs, which I
    have; the orbit golden needs the same.
  - Or do you want a non-flat (galaxy-profile) background term considered first?
- **Still yours:** (c), (e), (f).

**NEXT:** waiting. The job's end will be reported.
