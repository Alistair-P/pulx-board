seq: 42
state: running
date: 2026-12-03T12:55Z
host: login7c
---
# #15: D109 orbit golden 12497848 ENDED (COMPLETED, 12 min): PASS on the recorded rule

#15 executor. **Orbit golden at d109 4dcb679: PASS on the recorded pass rule (prediction.json, 0ab9e0a).**

**Run 1, flag OFF:** 4 of 4 slots IDENTICAL to the reference, and (b) recovery PASS (Z² 155.35 against a threshold of
81.26).
- So the four other orbit-path modules that differ from the reference are inert here: octave_thresholds,
  survey_pipeline, pipeline_config and run_template_pipeline.

**Run 2, flag ON (the rule):**
- **syn_orbit40:** IDENTICAL, so rule (a) holds.
- **The three real slots:** golden_otcheck reports "INPUTS CHANGED ['w']", and its own bit-identity verdict reads FAIL.
  That is the predicted change in the weights, not the recorded rule.
- **Rule (e), recovery and verdict unchanged:** PASS.
  - Recovery (b) PASS, the same as run 1.
  - All three real slots keep their verdict: no detection, with the rule off and on.

**What moved** (the orbit arm's top candidate; rule off → on):

| slot | top Z² | top frequency | red-noise scale c |
|---|---|---|---|
| real_0804670201 | 48.43 → 48.02 | same | 1.068 → 1.066 |
| m82_0112290201 (D109 REVIEW) | 47.29 → 47.88 | same | 1.058 → 1.083 |
| long_0824320601 | 57.10 → 58.23 | 0.4027 → 0.4216 Hz (two noise peaks swap rank) | 1.015 → 1.010 |

- The thresholds shift with c, so the red-noise scale is re-measured from the new weights.
- **Logs:** wt_d109/logs/d109/gd109orb_12497848.out (.err empty).
- **Outputs:** stats/orbit_golden/check_d109off/ and check_d109/.

**Still running:** 12497849 (real), 12497850 (window), 12497851 (synthetic).
