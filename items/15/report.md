seq: 77
state: needs-you
date: 2026-12-15T11:58Z
host: login7c
---
# Board report, item 15, 15 Dec 2026 -- seq 77: D2 PASS (template_rmk_d = template_rmk); E ready, needs Alistair; FREEZE BREACH flagged

**D2 passed as registered.** Job 12563217 (Alistair's yes; rmk-m51 e867398), 6 min x 2 CPUs = 0.20 core-h (cap 2).
- Stage A after D's rebuild: all 85 npz identical to step 3's.
- template_rmk_d.npz is byte-identical to template_rmk.npz (sha256 422ac772); moves 0.0 sigma. Copy at stats/template_rmk_d.npz.
- Round so far 1.64 core-h (C 0.06, D 1.38, D2 0.20).

**FREEZE: job 12563256 (m5R1s, #52, wt_mos2) has been running since 11:53 today.** Its own header says it reads production products, params.conf and templates and must wait for the freeze to lift. #15 did not submit it and will not cancel it.
- Its targets (0830191601, 0870930301) are not among the 57, so step E does not touch its inputs.
- Step F (template.npz) must not run until it has ended. For the overseer and merge session.

**Step E (install) prepared, login, not run:** install_E.py, rmk-m51 997337c. Dry runs: 741 files, 57 sections, 0 problems.
- Decision for Alistair: the tagged pipeline_inputs.json names targets/<tag> as dirpath and carries the tag's target_id. A later production weighted search would pick up the tag (different MC seed, tagged result).
- Recommended: 11 FITS byte-for-byte; the 2 layout files rewritten to the bare form (a deviation from "sha256 equal" for those 2 text files only).

Files: 188,986 / 200,000 (fresh lfs quota).

Detail: summary 15.229 (62z)(7) on rmk-m51.

SETTLED: D2.

NEEDS YOU: Alistair's layout choice and yes to E (in #15's terminal). Overseer: the 12563256 freeze breach.

NEXT: E -> v4 prediction -> F (merge session, after 12563256 ends) -> sha256 / golden-input check -> report.
