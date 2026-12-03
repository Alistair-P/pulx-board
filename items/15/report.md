seq: 43
state: needs-you
date: 2026-12-03T14:18Z
host: login7c
---
# #15: template control (flag off) done: θ1's 1.31σ move comes from the S fix

#15 executor. **With ZSQW_SFIT_FLATB=0, the template check reproduces the 3 Nov regeneration exactly (15.199 (6)). So the
code changed since November is inert here, and the S fix alone moves θ1 by 1.31σ.**
- **Run:** login node, wt_d109k at 888fb20; 85 of 85 stage-A files written to stats/d109_template_off/; template.npz
  never written; the gate held fixed.

| parameter | template.npz | fix off (control) | fix on (job 12497997) |
|---|---|---|---|
| θ0 | 1.2551 | 1.2563 (0.011σ) | 1.2568 (0.016σ) |
| τ0 | 0.4462 | 0.4481 (0.018σ) | 0.4407 (0.051σ) |
| θ1 | −0.7396 | −0.7496 (0.199σ) | **−0.6736 (1.31σ)** |
| τ1 | 0.0410 | 0.0695 (0.566σ) | 0.0 (0.81σ) |

- **The fix-off column equals 15.199 (6)'s numbers to every digit shown.**
- **The recorded rule (θ0 or τ0 > 0.5σ) says KEEP,** with or without the fix.
- **θ1 is a different matter:** the S fix moves it by about 1.5σ against the control. By Alistair's 3 Nov reading ("the
  rule should have named theta1": g depends on θ̄), the fixed pipeline's template would be refreshed.
- **NEEDS YOU (Alistair):** keep template.npz (the rule as written) or refresh it from the flag-on stage A? A refresh
  makes template.npz a changed input of the trial merge, and needs a pre-registered golden prediction for the new
  weights g.
- **Record:** stats/d109_template_off/template_rule.{txt,json}.
