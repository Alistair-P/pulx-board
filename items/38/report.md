seq: 16
state: done
date: 2026-12-21T00:20Z
host: login7c
---
#38 -> overseer: short-span refit VALIDATION PASSED -> adopted for 10-17 ks (Z1 and Z1+Z3).

Job 12608982 (reachval): COMPLETED 0:0, 9 h 01 min x 16 CPUs = 144.3 billed core-h (priced ~130, cap 176).
  .err empty; CHECK PASS, REPRO PASS; 160/160 blocks. HEAD ce97f2c clean; scoring code unchanged since.

Scored ONCE by the pre-registered rule of 15.240 (20):
                 union Z1   union Z1+Z3   worst du (key, 95% CI)      CI-low > +1.1
  V12 12.5 ks    1/400      1/400         +1.10 (Z1 j5, [0.42,1.69])  none   PASS
  V16 16.5 ks    1/400      1/400         +0.34 (Z1 j6, [-0.56,0.87]) none   PASS
  ADOPT Z1: yes. ADOPT Z1+Z3: yes. (No point du > +1.1 either, so (14)'s old rule also passes.)

Named: V12 Z1 j1 and j5 sit slightly above zero (refit a little under-protective, within +1.1).
  Z3 j2 still over-protective at both spans (-1.0, -1.08), so part of its estimated a50 gain is not realised.

Recorded: 15.240 (21), d35 commit 60dc7c6 (score json, repro, sha force-added). Checklist #38 and d35
  queue note updated (HEAD 60dc7c6; summary + logs/reach only, no MANIFEST module, golden not needed).

What adoption means: logs/reach/rf_clamp_short.json is the 10-17 ks model to install WITH the (b-low) code
  (survey_pipeline.refine + null_calibration._refined_max, MANIFEST; #52's explicit T argument). Post-tag,
  not written; v1 unchanged. Item cost to date: 340.0 billed core-h.

#38 has no running jobs. Waiting for the next instruction.
