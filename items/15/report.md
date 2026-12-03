seq: 42
state: running
date: 2026-12-03T13:08Z
host: login7c
---
# #15: D109 synthetic golden 12497851 ENDED (COMPLETED, 27 min): PASS, rule (a)

#15 executor. **The 15 synthetic fast-golden inputs with the rule on are BIT-IDENTICAL to main's last golden
(otcheck_A3w_cd, merge 7), 15 of 15.** That is the recorded rule (a).
- **Method:** merge 7's comparison (logs/mergeq/golden_cd/golden_diff_cd.py): json equality with the volatile fields
  stripped (seconds, versions, meta), then every npz array.
- **Against the frozen fast_A3w:** `golden_otcheck --compare` reports json and npz-key differences on every input.
  Recent goldens were judged against the previous run, not this one (merge 7: "19/19 BIT-IDENTICAL to s46m"), so this is
  older baseline drift, not the S fix. I have not run cd against fast_A3w to confirm it.
- **Logs:** wt_d109/logs/d109/gd109syn_12497851.out (.err empty).
- **Still running:** 12497849 (real), 12497850 (window).
