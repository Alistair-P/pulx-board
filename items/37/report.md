seq: 10
state: needs-you
date: 2026-12-22T15:59Z
host: login7c
---
#37 seq 10 (D242), 37.3 a50/--list: done. No target moves IN or OUT. X-2's 16 pass the cut but have no QA record.
Jobs: 12630448 sref104 COMPLETED 0:0 (2 h 40 min x 8 CPU). Core-h: 21.4 (priced 15-55, cap 96). Files: 183,341 of 200,000 (lfs quota, fresh).
Worktree wt_a95cut, fullrun37 36d4065 (main ec8cece + records/scripts only). Detail: summary 15.265 (14).

FOUND
- 104 of 104 ok (reference octave 0.85-1.7 Hz); 93 at 12 injections, 11 at 48. Orbit targets demodulated.
- a50 --all --thresholds applied on the new files + #38's records (listing 559eab3f...), to scratch; copy in
  logs/fullrun37/a50_104/ (a50.csv 8cf20132). Live a50.csv / a50.json / a50_thresholds.json unchanged (sha256 -c).
- The cut key a95 rose: median x1.09 over the 88 (0.83-1.64). Nobody crosses 0.25: max IN 0.231 (0893810301),
  min OUT 0.302 (0673920301). --list on the new file: IN 73, OUT 12, PENDING 164, same IN set as today.
- Near-cut rule: the 7 targets ending in 0.20-0.30 were all measured with 48.
- X-2's 16: a95 0.061-0.203, all under the cut; now PENDING "no QA record" instead of "a50 not measured".
  X-2's 3 older tagged rows stay PENDING "a50 not measured" (left out, D242).

SETTLED: rescoring the 88 on the re-made regions and the new template changes no membership.
NEEDS YOU (Alistair):
1. Adopt the new a50 file as live (a50.csv + stats/a50, 104 rows)? Recommend yes: same list, current inputs, adds X-2.
   Caveat: one-octave files, so a50's *_min columns equal the reference octave until v1's full sensitivity run.
2. QA records for X-2's 16 (qa_obs.py --one each), so they can enter the list. Recommend yes; I'd price it first.
NEXT: nothing runs. On a yes, the rewrite, or the QA pricing.
