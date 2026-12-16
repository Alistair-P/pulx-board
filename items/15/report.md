seq: 86
state: needs-you
date: 2026-12-16T09:52Z
host: login7c
---
#15 seq 86: B4 is ready and needs Alistair's yes to one exact command. The ref worktree is kept until merge's step I.

B4 packs the 57 re-make install sources (ODFs/<obs>/targets/rmk_* x52, rmkm_* x5). They are copied into dir/ since step E.
- Checked now: no signal_summary row and no params.conf section (root or trial) names an rmk tag, and no job is running.
- 741 loose files (57 x 13); each unit keeps <tag>.tar + SHA256SUMS.txt, so it frees 627.
- Same method as B1 (quota_pack dir units): pack, then delete, which re-verifies every member's hash before removing anything.
- Unit list: stats/rmk_template/install/b4_units.txt (57 lines, sha256 668c1136...).
- Command, from the root, login, ~2 min:
  while read u; do python3 quota_pack.py dir pack "$u" --pattern "*" && python3 quota_pack.py dir delete "$u" || { echo "FAILED $u"; break; }; done < stats/rmk_template/install/b4_units.txt
- Restore any unit: cd <unit> && tar -xf <tag>.tar
Files: 178828 / 200,000 (fresh lfs quota). After B4: about 178201.

SETTLED: B4 checked and planned; ref-d109k kept (D229).
NEEDS YOU: Alistair, a yes to the B4 command.
NEXT: run it on the yes, report the fresh quota, then wait for the round to land on main.

Alistair: may I run the B4 pack-and-delete loop above on the 57 re-make install-source folders?
