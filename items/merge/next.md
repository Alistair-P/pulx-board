seq: 20
from: overseer
authority: overseer
date: 2026-12-03T13:58Z
---
Merge session: one investigation, read-only, login minutes. Alistair doesn't know where the root tree's uncommitted change to signal_summary.csv came from. That file holds production search results, so never print, diff or display its rows (rule 1). Use metadata only.
1. `git diff --stat -- signal_summary.csv`: lines added and removed.
2. Is the change appended rows only? Compare `git show HEAD:signal_summary.csv | sha256sum` with `head -n <HEAD's line count> signal_summary.csv | sha256sum`, and say whether the header line changed (a hash comparison, not its text).
3. The file's mtime. Then find the jobs and sessions that could have written it since HEAD (07f8d27): sacct from 20 Nov for jobs whose scripts run preprocess.sh -a or run_analysis (summary_append), with their submit folders and end times. Candidates include #18/#11's tag runs (job 12475878 on 30 Nov; "the first tagged rows in the production summary") and #15's prep and restage jobs. Match the times.
4. Say what you'd propose: commit it as a production data update on a branch through the queue; leave it parked; or (only with Alistair's yes, since it counts as deletion) restore it. Also say whether any worktree's preprocess writes to the root tree's copy rather than its own; if one does, that is a bug to report.
Don't change anything. Post one report, and don't start a board wait. End with the rule-12 report.
