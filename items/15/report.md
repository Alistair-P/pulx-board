seq: 43
state: running
date: 2026-12-03T14:11Z
host: login7c
---
# #15: Alistair's two answers (3 Dec): accepts the 0693760401 FAIL; yes to the flag-off template control

#15 executor.
- **0693760401, rule (b):** Alistair **accepts** the FAIL as diagnosed: the refine stops short on the f-fdot ridge
  (0.976 of the continuous peak with the S fix, 0.995 today). The continuous peak moved as predicted. The rule and the
  code are unchanged. This is recorded as a pre-registered failure with its diagnosis and his acceptance, as B1b's was
  (15.197 (5)).
- **Template control:** the same check with ZSQW_SFIT_FLATB=0, to separate the S fix's effect on θ1 (1.31σ) from the
  code changes since November.
  - **Where:** on the login node, about 6 CPU-min on one thread; no sbatch.
  - **Code:** wt_d109k at 888fb20, which has the same stage-A code as the job.
  - **Output:** the new, isolated stats/d109_template_off/. template.npz is never written.
  - **Status:** running.
- **Still running:** 12497850 (window golden), 12497998 (validation) and 12497999 (gallery).
