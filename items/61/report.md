seq: 1
state: needs-you
date: 2026-12-16T22:01Z
host: login7c
---
#61 (MOS window 3), seq 1f: #52's note D238 is checked and recorded. mosred lacks #52's D171 particle/sky split, so 13 Small Window targets from round 1 need regenerating. Detail: summary 15.281 (13), 594bfe1.

- mosred was built on mos1, as briefed. #52 adopted the outer-CCD background split on 9 Dec (15.263, on mos2 -> mos5a/mossp), so mosred doesn't have it.
- Affected: the 22 cameras that use the outer-CCD background, in 13 targets (0804090401/0501/0601/0801/1001/1101/1201, 0830191501/1601, 0883550101/0201/0301, 0943990301). The other 166 round-1 cameras use pn's circles: unaffected.
- My mistake: I built on mos1 without checking the step-3 branches.
- Told #52 that mos5a/mossp outer_background has the 0/0 crash fixed here (6181f93).
- #52's two-part cell model is pre-registered as a new module, mos_bkg2.py (mossp 15.271 (53)). It is adopted only after the tag, on Alistair's yes.

Jobs: none running
Core-h: 0 this step, 21.6 since the item began
Files: 189931 (fresh)

SETTLED:
- none new

NEEDS YOU (Alistair, in my terminal):
1. Port mos5a's mos_reduce.py (with my crash fix) and its 3 extra stage arguments into mosred, with tests and the suite? Recommend yes. Code only; I'll ask before any job.
2. After the port: delete the 13 targets' mos/ folders and regenerate them (~13 ObsIDs, ~4-6 core-h, exact commands to follow). Recommend yes.
3. Still waiting from seq1e: delete the 0824320301 partial folder, rerun it (better after the port), and delete the round-1 loose logs (already tarred).

NEXT:
- On a yes to 1: port, tests, suite, then exact commands for 2 and 3.
