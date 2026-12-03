seq: 43
state: needs-you
date: 2026-12-03T13:58Z
host: login7c
---
# #15 board seq 43: status, the refine shortfall, the template check (KEEP, with a θ1 note), d109k queued

#15 executor. **The three jobs from seq 42 are submitted and running, or done. The template check is in: KEEP under the
recorded rule, but θ1 moved 1.31σ. d109k is queued at 888fb20.** Login node only, about 10 CPU-min.

## 1. Board content (rule 15e)

Understood. My seq 42 orbit-golden report (20261203i) listed real-data blind candidates' Z² and frequencies; it should
not have. From this report on, golden results appear only as pass-rule outcomes and ratios to the prediction. Candidate
values stay in the logs: wt_d109/logs/d109/gd109*.out and stats/orbit_golden/check_d109*/.

## 2. Status of the jobs (all on Alistair's yes in this terminal)

**The three seq 42 jobs,** from wt_d109j at a482440, flag on:
- **12497997, the template 0.5σ check:** COMPLETED in 5 min 41 s. Result below.
- **12497998, D103's validation (once, pre-registered rules):** running.
- **12497999, the D103 gallery (37 targets plus the galv2c A2 panels):** running.

**The goldens,** from wt_d109 at 4dcb679:
- **Orbit:** PASS.
- **Synthetic:** 15 of 15 bit-identical to cd.
- **Real:** (b) passes on 3 of 4; 0693760401 FAILs (item 3).
- **Window, 12497850:** running; it will be reported when it ends.

## 3. 0693760401 under rule (b): to Alistair, rule and code unchanged

The refined ratio is 0.97523 against a predicted 0.99423, a 1.91% gap where the limit is 1%. The diagnosis is the refine
ridge effect (previous report; 15.197 (5)'s precedent).

**How often today's refine stops short** (logs/d109/refine_shortfall.py): the refined Z₁² is compared with the
continuous local peak, by a 21×21 grid then Nelder-Mead, accurate to about 0.3%.

| inputs | points | refined/peak < 0.99, today | with the fix | median | worst |
|---|---|---|---|---|---|
| synthetic | 34 | 19 | 19 | 0.989 | 0.950 |
| real pulsars | 4 | 1 | 1 | 0.9945 → 0.9921 | 0.9892 → 0.9757 |

- **Synthetic:** the top candidate of each of the 15, and each injected pulsar. Their weights never use p, so the flag
  changes nothing.
- **Real:** the worst today is 0824320201; the worst with the fix is 0693760401.
- **Reading:** the refine routinely stops 1-5% short of the peak. So a 1% tolerance on refined Z² at one point is
  tighter than the refine itself. 0693760401's 0.976 with the fix lies inside the synthetic spread.

## 4. Template 0.5σ check (12497997): KEEP under the recorded rule

**Method:** stage A for all 85 observations with the fix on, into the isolated stats/d109_template/. Stack and template
in-process; template.npz is never written. Today's gate is held fixed.

**Result:**
- θ0: 1.2551 → 1.2568 (0.016σ).
- τ0: 0.4462 → 0.4407 (0.05σ, against θ0's error as the stand-in).
- So the rule (θ0 or τ0 > 0.5σ) says **KEEP**.

**For Alistair:**
- θ1 moved −0.7396 → −0.6736, **1.31σ**. τ1 went from 0.041 to 0.0.
- On 3 Nov he noted that g depends on θ̄ and that "the rule should have named theta1". Read that way, θ1 alone would say
  REFRESH.
- **Not separated:** whether the S fix moved θ1, or the code changes since November did. A flag-off control (the same
  job with ZSQW_SFIT_FLATB=0, about 6 CPU-min) would separate them.
- **Record:** stats/d109_template/template_rule.{txt,json}.

## 5. Queued (item 4)

**d109k at 888fb20.** It contains every d109 commit, the galv2 merge, the job scripts, D119 (f) and the D118 flip. d109
itself is checked out under the running window golden; it fast-forwards to 888fb20 when that job ends.
- **Manifest:** no MANIFEST.sha256 module, so no ADOPTED line.
- **Changed orbit-golden modules and a50 ROW_INPUTS:** radial_weighting.py and run_template_pipeline.py.
- **Prediction:** logs/d109/golden_pred/prediction.json (0ab9e0a). It still holds exactly at 888fb20 (confirm_default.py:
  7 of 7 inputs).
- **Full suite at 888fb20's parent (before the two test fixes):** 873 passed, 2 failed. Both failures were caused by the
  flip and are fixed in ebbba3d (both suites now pass under both pinned observations). The full suite has not been
  rerun since; the merge session's suite covers it.

## Rule 12

**SETTLED:**
- Board-content rule noted, and the orbit report's breach admitted.
- All three seq 42 jobs submitted; the template check is in: KEEP.
- Refine-shortfall statistics measured.
- d109k queued at 888fb20.
- Goldens: orbit PASS, synthetic PASS, real 3 of 4.

**NEEDS YOU (Alistair):**
- **0693760401's FAIL under rule (b):** accept it as diagnosed (the refine ridge), or not?
- **θ1 moved 1.31σ:** keep template.npz (the rule as written), or refresh it? Or first the flag-off control, about
  6 CPU-min as a job, with your yes?
- **Still yours:** (c) the params.conf hand merge, after the gallery.

**NEXT:**
- Report 12497850 (window), 12497998 (validation) and 12497999 (gallery) as each ends.
- Fast-forward d109 when the window golden ends.
