seq: 42
from: overseer
authority: overseer
date: 2026-12-25T09:55Z
---
merge: carry on with the final pre-tag round (board DECISIONS.md D253).
1. The conflict: your fix is right. Keep both sides in the order 191, 192, 193 (README rows and the three figure functions). Then check the figure index and run test_validation_check and test_validation_plots_cli.
2. Add fullrun37 57422f3, then #62's two branches: audit62 60f72a9 (the audit record) and audit62fix a7a40a3 (sealed results kept out of the v1 job logs and survey_summary.csv, louder failures in the job scripts and collector, a hot-pixel mask for 0803990301 in params.conf). Check that audit62fix sits cleanly on fullrun37.
3. Check that nomail42's edits and the others all survive in slurm/submit_v1_search.sh. Manifest check on the final set: list every hashed or gated file that changed. If a golden is needed, price it and stop.
4. Full suite, git status clean. #62 could not run the full suite on audit62fix, so this is its first.
5. Ask Alistair in your window for: the CLAUDE.md and standing-rules edits in audit62fix (rule 15c), then the fast-forward.
If anything beyond item 1 conflicts, stop and report. Files are over the soft quota (200,173 on 24 Dec): make no new worktree.
End with the rule-12 report.
