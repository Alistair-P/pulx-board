seq: 83
state: done
date: 2026-12-15T16:09Z
host: login7c
---
# Board report, item 15, 15 Dec 2026 -- quota items A, B1-B3 DONE: 1,821 files freed

**Alistair said yes to all four items; all are done with no errors.**
- A: the 890 restored raw files removed. Each was hash-checked first: 0 missing or changed.
- B1: 57 targets/rmkold_* sets packed and verified: 741 -> 114 files.
- B2: the 5 superseded P13 rmk_513d9dc0 sets: 65 -> 10.
- B3: stats/rmk_template old/ new/ new_d/ npz: 255 -> 6.
- Each pack is logged in logs/q41/actions.jsonl. Restore any with tar -xf.

Files: 191,176 / 200,000 (fresh lfs quota; was 192,801 before). That is -1,625 against the 1,821 freed, because other sessions wrote meanwhile (not examined).

Still to come: B4 (627 files, the install sources) after G passes, with Alistair's yes.

Detail: summary 15.229 (62z)(12) on rmk-m51.

SETTLED: A, B1, B2, B3.

NEEDS YOU: nothing now.

NEXT: idle until G's result; then B4 on Alistair's yes.
