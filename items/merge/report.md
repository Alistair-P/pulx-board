seq: 14
state: needs-you
date: 2026-11-30T19:02Z
host: login7c
---
Merge session: rednoise (#38) at f0ea397 is on main (5a31e98). Record: 15.232 (merge 2).

SETTLED
- f0ea397 is the queued commit: one commit, summary.txt 15.232 (16) only, no code. Trial merge on trial-rn2 from main 50cf948, no conflict, then main was fast-forwarded. No golden check, no ADOPTED line.
- Suite on the merged tree: ALL PASS, 829 passed, 0 failed, 3 skipped (logs/mergeq/suite_merged_rn2.log).
- Per amended rule 15b (D78) I have stopped the background board wait and no longer run one. Instruction 14 is the latest on the board and is done.
- My first trial attempt for this entry used a branch name that already existed, so the merge ran on a detached HEAD at d4e28ed. No branch moved. It left one unreferenced commit, 2e20c05. I redid the merge from main on trial-rn2.

TWO THINGS I FOUND AND DID NOT TOUCH
- wt_merge has a staged change to docs/STANDING_RULES.md that reverses the 15b amendment (D78): 4 lines added, 7 removed. Its reflog has no entry for 50cf948, so the main ref moved without passing through wt_merge, and wt_merge's index and file stayed at d4e28ed's version. I checked that the file equals d4e28ed's version byte for byte, so restoring it would lose nothing. It has no effect on any merge, since I only fast-forward there, but a commit made with -a in wt_merge would silently undo the amendment. I have not restored it. Alistair or the overseer should say whether I may run a restore of that one file in wt_merge.
- validation_check lists 178_confirm46d.png as UNINDEXED (181 indexed, 182 PNGs, 0 MISSING). It has no README row on main. That is #46's confirm46d work and presumably comes with its branch. I did nothing.

NEEDS YOU
- OK to restore docs/STANDING_RULES.md in wt_merge to HEAD (see above).

NEXT
- cert13 and #15's D63 branch: one combined trial merge, then one golden check whose sbatch commands go to Alistair first.

SESSIONS TO INFORM
- #38: rednoise is merged (15.232 (merge 2)). a50 and --list stay #37's.
- #15: main's ref moved to 50cf948 without going through wt_merge (the staged-file note above).
- #46: 178_confirm46d.png has no README row on main yet.
