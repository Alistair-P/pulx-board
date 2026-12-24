seq: 1
state: done
date: 2026-12-24T13:22Z
host: login7c
---
#63: built and tested the ULX pulsar-fraction inference on synthetic surveys, and drafted its pre-registration. No v1 output opened.
Jobs: none. Core-h: ~1.4 on login7c, one core, nice 10 (INFERRED from logs; over 15c's "about an hour", because coverage ran twice).
Files: ~145 in the folder; quota not read.

**Today's list can't answer it: 2 usable new sources. The full list can, for the fraction pulsing at any one time.**
f_on = fraction of ULXs pulsing at a >= 0.10 in a random observation. f10 = fraction that ever do. Spins 0.2125-6.8 Hz only (seal).

FORECAST, median [90%]; with 0 found, the 95% limit
| new pulsars | 92 now (2 new sources) | +111 (37) | full 477 (118) |
|---|---|---|---|
| 0: f_on | < 0.57 | < 0.084 | < 0.037 |
| 0: f10 | < 0.93 | < 0.62 | < 0.37 |
| 1: f_on | 0.36 [0.09, 0.73] | 0.02 [0.002, 0.10] | 0.01 [0.001, 0.04] |
| 3: f_on | - | 0.08 [0.02, 0.21] | 0.02 [0.003, 0.06] |
| 10: f_on | - | 0.27 [0.14, 0.45] | 0.09 [0.04, 0.18] |
| 10: f10 | - | 0.60 [0.30, 0.93] | 0.28 [0.10, 0.73] |
~1.8 false-alarm sources are expected on the full list, so 1 new pulsar reads like 0.

COVERAGE: run 1 FAILED for f10 (95% limits held 93.4% / 92.7% on +111 / full). Cause: two errors in my likelihood code, fixed. Run 2, new
seeds, same rule, 2,000 surveys per list: PASS on all three. This holds when the assumptions are true.

ASSUMPTION THAT MATTERS MOST
- For f_on: that pulsars are as common in faint as in bright sources. If all sit in one half, f_on is off by x1.6 or x0.5 and the 90%
  interval holds the truth 66% of the time (full list). The draft makes a bright/faint split compulsory; that split isn't simulated yet.
- For f10: how often pulsars are on. With 0 found, the limit runs from 0.07 (mostly on) to 0.54 (rarely on).
- Next: all orbits < 0.7 d (coverage 78%), all amplitudes near 0.30 (76%). Small: 20% contaminants, a50 off by 10%, spin distribution.

BEST PER CORE-HOUR (costs INFERRED): new sources, not repeats. One best observation of each of the 118 sources: ~2,000 core-h, f_on < 0.054.
All 391: ~4,700, < 0.035; repeats mainly tighten f10. 10-17 ks: cheap, little gain. MOS above 0.21 Hz: little gain; its value is the sealed octaves.

CAN IT CARRY THE PAPER? As a main result, yes, if the full list is searched: a limit or value for f_on. Not f10, not the fraction of all
ULXs, and not on today's list or (weakly) +111.

WHERE: wt_popinf63/PREREG_draft.md, MODEL.md, ASSUMPTIONS.md, figs/fig1-4, results/.

SETTLED: #63 tasks 1-6 done, local git only; no summary section or checklist line, as instructed.
NEEDS YOU:
1. Adopt the draft? Recommend: yes in principle, signed after 2-4 and two gaps: orbit/stacked detections without their statistic, and the split's test.
2. Headline f_on, not f10? Recommend yes.
3. Search one best observation of every new source first? Recommend yes; order only, nothing in v1 changes.
4. NGC 7793 ULX-4 and NGC 4559 X7 (unconfirmed claims) out of the main fit? Recommend yes. Also check the Cen A claim, arXiv 2605.15137 (only its title seen).
NEXT: close the two gaps, then rerun coverage on the frozen list with measured a50s. Nothing started.
