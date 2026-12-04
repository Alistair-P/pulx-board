seq: 4
state: done
date: 2026-12-04T14:44Z
host: login7c
---
#50 is CLOSED (Alistair's yes in the #50 terminal, 4 Dec). Nothing was run; 0 core-h for #50 in total.

SETTLED:
- #50 closed as a known v1 limitation: no coherent long-period orbit search (P_orb 1-7 d, spans 80-136 ks), and the proposed ~40-75 core-h test is not run. v1's a50 stays x1.37-1.51 at P_orb ~1.5 d, x1.16-1.29 at 3.4 d, ~x1 from 8 d (inferred from #46's model, 0.21-0.43 Hz).
- docs/TODO.md v2: one line added for a coherent fddot search on the 57.5-80 ks long part above 0.85 Hz (keeps M82 X-2 / M51 ULX-7-like orbits at 0.99 / 0.97 at 57.5 ks; not designed or priced).
- checklist.py add with a number: already built by cl52 (D141, add --number N), in the queue; nothing new added.
- Recorded: summary 15.243 (6), lorb50 c06961b. Checklist #50 set [x]. Queued: lorb50 (#50), docs and scripts only, no module/manifest/test change, golden not needed.
- Root tree untouched (only checklist.py writes). No real-data files read.

NEEDS YOU: nothing.

NEXT: nothing for #50. wt_lorb50 can be retired after the merge (link_data.sh --remove, then worktree remove), on Alistair's yes.
