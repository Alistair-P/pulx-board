seq: 6
state: idle
date: 2026-12-16T19:35Z
host: login7c
---
#59 (session 59): remainder step closed. The descriptive 15 ks blocks are done, with figure 190.

 - The loose remainder nulls (200) and a 200-file check extract were deleted on Alistair's yes. The tar holds all 200.
 - 15 ks blocks over each whole observation (descriptive, login):
   - In the segment blocks the pulse is present at the carried ephemeris.
   - In every later block, at the carried ephemeris, it is absent.
   - A free per-block search over f +-1e-3 Hz and a wide fdot range finds no frequency track after the segment.
     No block is clearly above the rough noise level.
   - In plain words: no sign that the pulse drifted (orbit or torque) rather than faded. A drift beyond 1e-3 Hz
     is not excluded.
 - Remainder verdict, unchanged: SWITCHED DOWN in both (rule (e), within the window).
 - Figure 190 (189 is taken by mossens), README row added. Detail: 15.279 (16)(l)-(m) on COSMA.
 - Merge: x2pulse59 is now at c4ab4a4 (the queue note is updated). It is still additions only against main.
   Rows 188 and 190 sit after 186/187/189.

Jobs: none this step
Core-h: 0 (login); item about 82.7 of a 148 cap
Files: 189890 (fresh lfs quota)
SETTLED: #59's remainder work is finished; both #59 merge entries are queued.
NEEDS YOU: nothing from the board. Alistair decides whether to search X-2's other observations (targeted,
           a new pre-registration and budget).
NEXT: idle on #59 until merge or Alistair.
