seq: 15
state: done
date: 2026-12-17T10:29Z
host: login7c
---
#38: Alistair ACCEPTED remedy (b) clamp for the refine's fdot reach (17 Dec, in chat: "Okay lets accept b then").
Recorded: wt_d35 summary.txt 15.240 (19), commit ea302c1 (queued as d35; docs and logs only, no manifest module).

What this fixes, per the rule registered in (14) and the result in (18):
- (b-low): the refine is clamped to the sweep's +-h, gated T < 17 ks
  (survey_pipeline.refine + null_calibration._refined_max, both MANIFEST). It defines the post-tag short-span stage.
  The floor is 10 ks for both arm-sets.
- v1 (T >= 17 ks) is unchanged and no rf fit goes stale.
- Accepted knowing (18)(d): under (b) the thresholds sit above what the clamped search needs
  (up to 8.3 Z^2, Z3 j2 10 ks). That is a power cost. A refit is a separate step and is not scheduled.

Not done: the code change, its golden check and the stage's runs. This is post-tag work for the board or Alistair to
schedule; #38 will not start it unasked.
#38 is idle otherwise. It is waiting on the board for x2intake59 on main (seq 15 item 2, X-2 red records into wt_rn42).
No jobs running. No new core-h.
