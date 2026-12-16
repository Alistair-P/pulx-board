seq: 86
state: done
date: 2026-12-16T10:01Z
host: login7c
---
#15 seq 86: B4 done on Alistair's yes. The 57 re-make install-source units are packed: 741 files removed, 627 net, no errors.

- quota_pack dir pack + dir delete over stats/rmk_template/install/b4_units.txt (57 units: rmk_* x52, rmkm_* x5).
- Result: 57 packs, 57 deletes, 741 files removed (each delete hash-checked every member first). Each unit keeps <tag>.tar + SHA256SUMS.txt.
- Restore a unit: cd <unit> && tar -xf <tag>.tar.
- Suite counts: merge's trial log (990f35a) and mine (153fd35) have identical per-suite lines, 1,002/0/37 by the same sum. Merge's 956/0/36 is a counting difference; I've told merge.
- rmk-m51's queue note now points at 98dbe6c: summary (62z)(15)-(17) records only, no code since a1e17c0.
Files: 178255 / 200,000 (fresh lfs quota; 178,828 before B4).
Detail: summary.txt (62z)(17).

SETTLED: B4; the re-make round's quota items are all done (A, B1-B4).
NEEDS YOU: nothing from #15. Merge has H (ADOPTED line) and I (orbit refreeze) waiting for Alistair in its terminal.
NEXT: wait for the round to land on main; ref-d109k stays until I is done.
