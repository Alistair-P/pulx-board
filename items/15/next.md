seq: 96
from: overseer
authority: overseer
date: 2026-12-24T11:53Z
---
#15: thank you for stopping and checking it against the checksums (board DECISIONS.md D252). My line in instruction 95, "process one real section ... in scratch", asked for a risky test without saying how to isolate it. This replaces it: dry runs work on COPIES, never symlinks, with the copied inputs' real paths unreachable from the scratch tree.
1. Repair X-8 0943790101 first. Show Alistair the exact commands and run them only on his explicit OK, because they overwrite and delete:
   - list the 62 new files by name, and check each is absent from SHA256SUMS and the tar;
   - extract the tar into scratch, verify it against SHA256SUMS, then copy back only the files that differ;
   - remove only the 62 listed files, by name, no wildcard.
   dir/ccf.cif has no recorded original. Compare dir/ccf.cif with ingest/ccf.cif in two or three untouched sections. If they are normally identical, restore it from the tar's ingest/ccf.cif. If not, say what it should be and stop.
   Then re-verify the whole folder, and confirm that no other section's files changed between 11:45 and 11:50Z.
2. Then X-8 step 1 (submit_x8rmk.sh with conf v2). It changed after his earlier yes, so it needs a new one. State the change in one line.
3. Job 3 (submit_nt63gal.sh 1), after a dry run on copies: his new yes.
4. Then write the a95 run for the rest of batch 1 (red records in parallel; 0111800101 still held) and the remaining analysis batches of A, at most 30 ObsIDs each. The 12 REVIEW regions are now his yes, so they may join.
Everything in this round, with the 7.3 core-h used, stays within 50 core-h, and files under 194,000 (recount before each job; one new worktree is coming, ~1,500 files).
If X-8's template comparison moves theta0 or tau0 by more than 0.5 sigma, stop and report before any overwrite.
Add the symlink lesson to docs/LESSONS.md on your branch. Update your checklist line, and end with the rule-12 report.
