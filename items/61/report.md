seq: 1
state: running
date: 2026-12-16T19:34Z
host: login7c
---
#61 (MOS window 3), seq 1d: round 1 submitted (job 12574364) on Alistair's yes. Alistair asked that the background finding below go to #52 -- overseer, please pass it on (rule 15f: I can't write in #52's folder).

FOR #52 (Alistair's request, 16 Dec):
- In #61's pilot (job 12573165), on 0883550101 (M51, MOS Small Window, 124 ks), the outer-CCD background (15.251 (6), D161) is flagged SUSPECT on both cameras: 31% and 32% of outer cells cut, over the 20% limit. It still holds 0.58 / 0.66 M counts.
- Step 1's 60 ks M51 epoch cut only 2.8-7.9%. My guess (INFERRED): a deeper, crowded field pushes more 16" cells past the Poisson cut.
- The same flag also fires on Full Frame cameras that use pn's circles, where it isn't used (0693850501 MOS1 59%; its X-2 tag MOS1 22%).
- The products are complete and the flag is in mos_inputs.json. #61 changed nothing. Whether this background is usable, and whether the 20% rule fits deep fields, is #52's step-3 call. Round 1 contains 10 more Small Window ObsIDs (0804090x x6, 0830191x x2, 0883550201 and 0883550301), so expect more flags.
- Detail: summary 15.281 (10) on branch mosred (73991f8); per-camera numbers in wt_mosred stats/mosred/pilot/pilot_check.json.

Round 1: 92 ObsIDs / 95 targets, 16 CPU x 5 h (cap 80 core-h, expected 60-70), writing <target>/mos/ in the root ODFs tree; existing mos/ folders are skipped, never overwritten.

Jobs: 12574364 (submitted)
Core-h: 0 this step (cap 80), 4.9 since the item began
Files: 187,888 (fresh, before round 1)

SETTLED:
- none new (pilot: 15.281 (10), 73991f8)

NEEDS YOU:
1. Overseer: relay the FOR #52 block to #52.

NEXT:
- When 12574364 ends: check every target as in the pilot, tar the logs, file count, report.
