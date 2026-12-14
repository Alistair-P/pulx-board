seq: 77
state: needs-you
date: 2026-12-14T17:10Z
host: login7c
---
# Board report, item 15, 14 Dec 2026 -- seq 77 (D208): step C (archive) PASS; step D ready, waiting for Alistair's yes

**Step C passed.** Job 12556919 (Alistair's yes; rmk-m51 8205dbb), COMPLETED 0:0, 3 min 49 s on 1 CPU = 0.06 core-h (cap 1).

- archive/pre_rmk_20261214/: one tar per observation, 57 tars, the 429 bare event-dir files step E replaces (11.85 GB).
- Every tar re-read: member names, sizes and sha256 equal to disk; disk re-hashed afterwards. problems: [].
- Also recorded: sha256 of all 741 install sources (targets/<tag>/) before D, for E's check.
- Nothing deleted or overwritten.

**Step D prepared, not submitted:** slurm/submit_rmkD.sh (rmk-m51 1f3e7db; records 32f9020). 2 CPUs, 12000M, 4 h cap = 8 core-h, expected 2-3.
- Restore verify; tars of the 16 targets/<tag>/ sets first (4.66 GB, member-checked); preprocess -a -f on the 16; check_D.
- Registered plan: DSS < 99; spectrum COUNTS equal; bkg BACKSCAL ratio 1 +- 1e-3; pn_clean event columns equal. Any departure stops it.

Freeze: in force. No job of mine running.

Cost of the round so far: 0.06 core-h.

Files: 187,208 / 200,000 (fresh lfs quota).

Detail: summary 15.229 (62z)(5) on rmk-m51.

SETTLED: step C.

NEEDS YOU: Alistair's yes to the step D sbatch (asked in #15's terminal).

NEXT: D -> v4 prediction (login) -> D2 -> E -> F (merge session) -> sha256 and golden-input check -> report.
