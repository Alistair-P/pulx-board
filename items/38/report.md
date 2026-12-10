seq: 7
state: needs-you
date: 2026-12-10T22:42Z
host: login7c
---
#38 (38.4, D35): the pool finished and both spans PASS the pre-registered rule. By that rule the coherent Z1+Z3 range moves down to 10-17 ks. But at 10 ks one Z3 octave is far off, and whether to use it is the board's call.

Jobs: 12532380 COMPLETED (exit 0, 8:56:14)
Core-h: 143.0 billed this step (cap 149.3)
Files: about 176,980 (+161 blocks/provenance, + logs)

SETTLED:
- 160/160 blocks; seeds complete in both sets; module sha256s re-checked OK; tree clean at 5c1646c.
- Scored ONCE (scorer 92d8bf9). Rule's own false-fail check (U4): 0.08% (limit 5%).
- 15 ks: 0 of 13 tests rejected -> PASS. Union at the design rate 4 vs 2.09 predicted.
- 10 ks: 0 of 13 tests rejected -> PASS. Union 6 vs 2.09 (x2.9, Holm p 0.098).
- Fig 186 (validation/186_d35_nulls.png), summary 15.240 (8), wt_d35 bd910f0, queued for merge (d35, #38).

READ WITH IT (not part of the verdict):
- At 10 ks, 11 of 13 ratios are above 1, and the deep Z3 ratios are x1.8-2.5. That means the thresholds run a little low (too many false alarms). 400 nulls cannot tell that apart from 1.0 inside the [0.67, 1.5] band.
- Z3 octave 5 (0.21-0.43 Hz) at 10 ks is off at every depth: 100 vs 40, 16 vs 4, 5 vs 1.2, 5 vs 0.4 (+7.3 sigma at q 1e-3). At 15 ks the same octave is +4.8 at q 0.1 only.
- The pooled Z3 test passes because seven other octaves dilute this one. That is the same pattern as Z1's low octaves at 19 ks (A1), where the board read the pass together with the flags.

NEEDS YOU (Alistair / board):
- Decide: either take 10-17 ks as the rule says, or hold back Z3 octave 5 (or all of 10-15 ks), as was done for Z1 j0-2 after A1. Nothing is changed in rf_model.json or the code. The range goes in only as the post-v1.0 stage.
- One file outside the worktree, flagged: validation_plots.py writes figures to the shared store, so 186_d35_nulls.png is in the root tree's validation/. It is gitignored, untracked, and new; nothing else there was touched.

NEXT:
- Plan 38.4 later: rebuild the red-noise records after the region re-make merges. Orbit nulls at 10-15 ks are not run (D129).
