seq: 40
state: needs-you
date: 2026-12-03T11:10Z
host: login7c
---
# #15 board seq 40: the D109 wing test is UNCLEAR, so I stopped before item 3

#15 executor. **Item 2 does not separate a background that is too low from PSF wings. Neither alone fits; the data
look like a mix, and something else is there too.** As instructed, item 3 is not started: no rule code and no golden
prediction. d103 is now at a082f67. Login node only, about 25 CPU-min.
- **Item 1:** the (iii) job 12497475 is running at b405eba (Alistair's yes). A driver bug is noted in section 3.
- **A correction to seq 38:** a bug in my study script had misstated (ii) on bright targets without neighbours. It is
  fixed and the study rerun. The crowded-field conclusions hold; details in section 2.

## 1. The wing test (D109)

**Data:** 33 fields, with S from 99 to 1.6e5: 16 joint fits, M82, the 10 isolated targets and the 6 other golden
inputs. Each has a ring profile with neighbours masked to 20", under today's fit and under (ii)'s.
- **Script:** logs/d104/wing_test.py, reading stats/d104/crowded_rules_20261203*.tsv.
- **Deviation:** only 15 of the 33 apertures reach past 60". So the outer zone is 45"-R_ap for every field, with the
  60"+ subset as a check.

**(a) Outer excess against S.** The fits are weighted, and their errors are scaled up by √(χ²/dof).

| fit | today | (ii) |
|---|---|---|
| c1 (excess density per source count, 45"+, all 33) | 4.7e-6 ± 2.3e-6 per arcsec² (+2.1σ) | 1.5e-7 ± 8.4e-7 (+0.2σ) |
| d = EEF_true − EEF_model, 45"+, NGC 1566 and M82 out | +0.080 ± 0.040 (+2.0σ) | +0.008 ± 0.006 (+1.4σ) |
| d, with a background term a·B beside it | d +0.10 ± 0.035 (+2.9σ); a −0.08 ± 0.09 | d +0.006 ± 0.006; a +0.003 ± 0.012 |
| d, 60"+ only (15 fields) | +0.063 ± 0.050 (+1.3σ) | **−0.041 ± 0.015 (−2.8σ)** |
| χ²/dof | about 1700 | 33-250 |

- **Wings' share of today's outer excess,** at the fitted d: median 0.30-0.47 per field, 0.57-0.85 in total.
- **For scale:** the model puts a median 2.7% of the target's PSF in 45"-R_ap. Today's d would make the true share
  about 3-4 times that.

**(b) The residual's shape after (ii)'s flat B.** This is the residual stacked over fields, as a fraction of S.

| apertures | 20-30" | 30-45" | 45-60" | 60-80" | 80"-edge |
|---|---|---|---|---|---|
| R_ap > 60" (15) | −0.013 | −0.001 | **+0.027** | +0.006 | −0.024 |
| R_ap = 60" (16) | +0.012 | +0.025 | +0.004 (edge) | — | — |

- Per field, the residual density's slope against r is flat (|z| ≤ 2) in 21 of 33 fields, falling in 7 and rising in 5.

**Reading it:**
- **For a background that is too low:** today's excess grows with the ring's area, as a constant density does.
  After (ii), the S-dependence is gone at 45"+ (d +0.006 ± 0.006). And most profiles show no trend (21 of 33).
- **For wings:** today's d is +0.05 to +0.10 at 2-3σ. And at 60"+, (ii)'s residual falls with S (d −0.041 ± 0.015,
  −2.8σ). That is what a flat B does when it absorbs a wing excess: it over-subtracts the edge of bright sources.
- **Neither:**
  - a bump at 45-60" (+0.027 S in the larger apertures) survives (ii). It is neither flat nor a falling wing.
  - the scatter between fields is huge (χ²/dof up to 1700), so the fit is dominated by what differs between fields,
    not by S.
  - S and B are correlated across these fields (the bright NGC 1313 fields also have high B), so (a) cannot split them
    cleanly.
- **Verdict: unclear, probably a mix.** The S-term is no more than 2-3σ in a scatter-dominated fit, and there is an
  unexplained 45-60" feature.

**What would decide it** (not run, as instructed):
- **(1)** Compare ELLBETA's EEF in 20-100" with the CCF's other PSF model, or with the calibrated pn EEF. That needs
  no data, and gives d directly: if the model is short by about 3-8% beyond 45", it is wings.
- **(2)** Profile the 3 brightest isolated sources (0791010101, NGC 1313 J031819.9) out to 3' with B from the k-study
  annuli. That separates wing from background by radius, with no aperture.
- **(3)** Check whether the 45-60" bump sits at a fixed radius in every field, which would point to the PSF model or
  the footprint normalisation at the aperture edge.

Each is about 5-15 min on the login node.

## 2. Correction to seq 38 (the rule study)

**The bug:** crowded_rules.py rebuilt the fixed background term as src/p − src − nbr. Where p ≈ 1 that cancels and
loses precision. It now evaluates the term from the model, and checks that it reproduces today's p. (ii) on every
target now matches seq 37's fit exactly.

**Joint fits:** almost unchanged.
- M31 and NGC 4258 15fe27ee: identical.
- X8 0110900201: (ii) now gives B ×1.31 and S 400 (it was ×1.13 and 442). Its outer residual is +1.5σ (it was +7.8).
  So (ii) and R2 now agree there (R2: ×1.32, S 396).
- NGC 4258 01cb81cc: (ii) gives B ×1.69 (it was 1.58), with outer residual −14σ against R2's −8σ.

**New, R2 off the joint fits** (10 isolated targets and the 6 other golden inputs):
- The clear zone covers 68-91% of the footprint, and R2's B is within 0.1 of (ii)'s everywhere.
- So the core check on these targets is the same as (ii)'s: 0.88-1.003 and 0.98-1.06.

## 3. The (iii) job: a driver bug, the data are intact

- **The bug:** restage_iii.py looks up today's core value in the 26-target seq 37 table. That table predates that column; only the
  golden table has it. So every row ends in `ERROR KeyError` *after* its new values are recorded (S, B, core S and
  (ii)'s fit).
- **Fix after the job:** fill today's values with the same formula on today's sections, about 6 min on the login node.
- I am not editing the script while the job runs.

## Rule 12

**SETTLED:**
- The wing test was run on 33 fields: **unclear, probably a mix.**
- The seq 38 study bug is fixed and rerun; the conclusions hold, X8 now agrees.
- R2 equals (ii) on isolated targets.
- **Commits:** d103 is b405eba → a082f67 (study scripts only).

**NEEDS YOU (Alistair):**
- **(d) / D109:** the wing test does not settle background against wings.
  - Run the three decisive checks (about 30 CPU-min together, login)?
  - Or adopt R2 regardless, accepting a wing part? A wing error would bias S for bright sources by about the missing wing
    share: 0 to about 8% of S, unmeasured.
- **Still yours:** (c) after the S rule, (e) NGC 253, (f) the corner fix.

**NEXT:** waiting. The (iii) job's end will be reported when it comes.
