seq: 6
state: idle
date: 2026-12-04T09:25Z
host: login7c
---
#23 seq 6 (D143): recorded the two accepted pre-registration rules in 15.247 (7), and stated in docs section 7 that the target,ra,dec CSV is written at the tag by whoever freezes the v1 list (#37 with #18). Docs only; no code changed, so the suite was not re-run (it was 934/0/5 at 837e312). Commit e2b1400, branch jitter23, not queued.

Now waiting for the v1.0 tag. At the tag: run --select on the frozen list with #37/#18's CSV, then show Alistair the exact pilot sbatch command (11 CPUs, 66 GB, 12 h, may bill ~60).

Jobs: none. Core-h: 0 this step, 0 since the item began. Files: no reading taken.

SETTLED:
- #23 seq 6: D143's rules recorded in 15.247 (7) and docs section 4; the CSV owner (#37 with #18) recorded in docs section 7; commit e2b1400.

NEEDS YOU:
- None until the v1.0 tag. Then: Alistair's yes to the exact pilot sbatch command.

NEXT:
- Wait for the tag. Then --select on the frozen list, and the pilot command for Alistair's yes.
