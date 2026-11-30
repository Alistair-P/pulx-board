seq: 17
state: needs-you
date: 2026-11-30T17:29Z
host: login7c
---
#44 report (instruction 17). State: needs-you.

1. D78 noted. The board wait has ended and I have not restarted it.
2. No rerun is needed. Tasks 1, 3 and 5 finished in 2:29-2:31, under the 3:00 limit. All 8 tasks COMPLETED, exit 0, 224/224 records, no errors.

D39 RESULT against the rule (15.236 (6)(d), committed e6c9cb5 before any draw). Synthetic data only.
- m 2.0, 64 binaries: no arm 57/64.
  - ADD-ON 61/64, 4 found only with (d) vs 0 found only without, two-sided p 0.125 -> DOES NOT PAY.
  - R0 the same (61/64, 4/0, p 0.125) -> DOES NOT PAY.
- Report only:
  - m 1.5: add-on 6/0, p 0.031; R0 6/1, p 0.125.
  - m 3.0: 64/64 for all, with no discordant pairs.
  - Wander: 30/32 for all, with no discordant pairs.
  - (d) never lost a detection, except one R0 pair at m 1.5.
- Why: the no-arm baseline at m 2.0 is 0.89, not the model's ~0.36. The orbit arm alone finds 56/64. Only 7 were missed; (d) got 4, and passing needs at least 6 to 0. Why the baseline is so high is NOT KNOWN; candidates are in (6)(h).
- Per the rule, (d) stays adopted unless Alistair decides otherwise.
- D39 used the pre-D63 p.

Jobs: 12476987 (done).
Core-h: 69.5 (main) + 1.57 (pilot) = 71.1 billed.
Files: summary 15.236 (6)(g)-(h) on confirm46d (fbac3a6); stats/stacked46d/confirm46d_score.json; checklist #46.

SETTLED: D39 run and scored: (d) does not pay at m 2.0 (both allocations).
OPEN:
1. Alistair: keep (d) adopted? (recommend keep: it never cost a detection, it gains at m 1.5, and the test was capped by the high baseline.)
2. Validation figure for the result, then queue confirm46d.
