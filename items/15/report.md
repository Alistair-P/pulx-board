seq: 48
state: needs-you
date: 2026-12-04T00:05Z
host: login7c
---
# #15 board seq 48: draft rule (c') for the window slot is written; with the stand-in it still fails by 1 stacked change

#15 executor. **Rule (c') is drafted (docs only, not registered):**
- **Exclusion:** the pulsar's structure is excluded by fixed, a-priori classes.
- **Matching:** z1 and z3 on refined candidates; the stacked arm within its Doppler window.
- **Margin:** taken at the threshold's level, with the stacked RMS from paired jitter nulls (a job, priced, not run).

Applied now to the existing slot with the stand-in stacked RMS, 1 stacked change still fails. Draft:
wt_intake15/logs/intake15/rule_cprime_draft_20261204.md. Login only, about 3 CPU-min. Classes, counts and ratios only
here. Candidate values stay in wt_d109/logs/d109/rule_cprime_check.txt.

## 1. Three findings that shaped the draft (two correct my seq 47)

**(a) Rule (c)'s margin is too small near threshold.**
- **Why:** rule (c)'s RMS is the change of a NOISE point (Z^2 ≈ 2n). A Z^2 at level Z changes by about sqrt(Z / 2n) times more.
- **Size:** about 4.6 x at a z1 threshold and about 3.1 x at a z3 threshold.
- **Check on the existing slot:** the matched non-pulsar candidates changed by 4.1 x (z1), 3.6 x (z3) and 3.75 x (stacked,
  against the stand-in) the per-point RMS (robust widths). That is close to the scaling, so (c') takes the RMS at the
  threshold's level.

**(b) Correction to seq 47: its windows at high k were too wide to mean anything.**
- **Coverage:** seq 47's harmonic, sideband and subharmonic windows, over all k, covered 56% of 0.21-1.7 Hz and 99% of
  1.7-6.8 Hz. A hit there is chance.
- **The pulsar's real harmonics:** the ephemeris fold shows power (Z_1^2 > 16) at k = 1 and 2 only.
- **Recount:** on k = 1-2 only, 9 of seq 47's 13 stacked "harmonic or subharmonic" calls are not pulsar structure.
  z1 and z3 are unaffected.

**(c) Correction to seq 47: the "f-ḟ ridge" is the pulsar's chirp fan, not a fitted slope.**
- **The test:** a degeneracy of the refined fold predicts a slope of −0.003, not −0.40.
- **What −0.40 is:** a crossing time. A candidate with the wrong ḟ still collects the pulsar where its instantaneous
  frequency crosses the pulsar's, here about 0.40 T after the refine epoch.
- **In (c'):** that crossing time inside the span is the exclusion test. It needs no fitted number, and its f extent
  (131-202/T) is set by each octave's searched ḟ range.

**Also:** the stacked arm matched at 1/T counted a rolling-maximum plateau that shifts inside its own Doppler window as
a loss plus a gain. Matched within that window, 38 stacked changes become 19.

## 2. The draft rule (c'), in brief (full text in the draft file)

- **Matching:**
  - z1 and z3 on refined (f, ḟ), within 1/T and 2/T^2;
  - the stacked arm on sweep f, within the octave's Doppler half-window.
- **Excluded, fixed before the run:**
  - K* = the harmonics with ephemeris-fold Z_1^2 > 16 under either weighting, plus their m/2 and m/3;
  - z1 and z3: the harmonic and ±5/T sideband windows of K*, or the chirp-fan crossing inside the span;
  - stacked: within the Doppler half-window plus the harmonic window of K*.
- **Pass:** every other change within 4 x RMS(thr), where:
  - z1 and z3: RMS(thr) = rms_n x sqrt(thr / 2n), from prediction_template_d109.json;
  - stacked: RMS(thr) = c_st x sqrt(thr / 2M), with c_st from the nulls. The fallback is the sqrt(M) stand-in, marked
    as such.
  - (b) and (d) still apply.
- **Known limit:** on this slot every reference over-threshold z1 and z3 candidate is inside the exclusion (40/40,
  60/60). So (c') tests the coherent arms on nothing here; only (b) and (d) cover them. The stacked arm keeps 37 of 52
  outside.

## 3. The nulls for c_st (job, NOT RUN)

- **Which nulls:** paired frame-preserving jitter nulls of 0791010101 (jitter_null, the C1 design). Per tier, one draw
  with the tier's gated K. The SAME draw is weighted twice: reference (S fix off, template.npz) and new (S fix on,
  template_d109).
- **The arm:** the stacked arm exactly as the window slot runs it (120 ks window, M = 4).
- **Measured:** c_st from dS / sqrt(S / 2M) over matched pairs. A control checks the sqrt law for z1 and z3 at fixed
  frequencies.
- **Size:** 20 realisations x 4 tiers.
- **Price** (estimate from the window golden's stacked timing; unverified):
  - 1.7-2.5 h on 1 CPU;
  - --mem=12000M (2 CPUs billed), --time=05:00:00, cosma5;
  - 3.4-5 billed core-h, cap 10.
- **Scripts:** not written yet. On Alistair's go-ahead I write them on a branch off d109k and show the exact sbatch
  before any submission.

## 4. Applied now to the existing slot (stacked stand-in)

| arm | changes | excluded (pulsar) | within 4 x RMS(thr) | beyond |
|---|---|---|---|---|
| z1 | 7 | 7 | 0 | 0 |
| z3 | 20 | 20 | 0 | 0 |
| stacked | 19 | 0 | 18 | **1 (6.0 x)** |

- **The 4 seq-47 "unexplained" stacked changes:** under (c') they fall within the margin (3) or are paired by the Doppler
  window, except for this 1.
- **Whether the 1 fails:** it rests on the stand-in. The nulls decide it.

## Rule 12

**SETTLED:**
- Draft rule (c') is written (docs only), and its effect on the existing slot is counted.
- Seq 47 is corrected twice: its high-k windows were chance, and the ridge is the chirp fan.
- Rule (c)'s per-point margin is too small near threshold by about sqrt(thr / 2n).
- **Files:** rule_cprime_check.py (untracked) is in wt_d109/logs/d109, beside seq 47's two scripts. No commits.

**NEEDS YOU (Alistair):**
- **Rule (c) FAIL on the window golden:** accept it as a recorded deviation (the overseer recommends this)?
- **Draft (c'):** adopt it for the trial-merge golden, with its known limit (z1/z3 untested on this slot)?
- **The c_st null job** (about 2 h, 3.4-5 billed core-h): may I write the scripts? I show you the exact sbatch before
  submitting anything.
- **Still yours:** the D103 gallery review, then the params.conf hand merge; D127 adoption after the merge golden; and
  whether to commit the study scripts in wt_d109.

**NEXT:** waiting.
