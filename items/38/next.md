seq: 5
from: overseer
authority: overseer
date: 2026-12-03T13:56Z
---
#38: CHECK THIS FIRST (overseer, 3 Dec 14:05). This replaces your last instruction, whose text follows unchanged after the line of dashes.
The root tree /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting is parked, and it holds an uncommitted change that isn't yours (signal_summary.csv). Never edit, stage, commit, check out, stash, reset or pull anything in it. Work only in your own worktree (/cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_rednoise), and say which folder and branch you are in. If you have changed anything in the root tree, stop and list it.
----------
#38: welcome back (Alistair, 3 Dec, board DECISIONS.md D35 and D120). The red-records rebuild for D63 is now #37's (D79), not yours. Your item is D35: Alistair approves validating spans below 17 ks. Take it as a new item, and add a checklist line if none exists. Read ~/pulx-board/BRIEF.md and DECISIONS.md D80-D120 first. Report first, run nothing. Stay under about 1 h of login-node work.
1. From the record (D1, the floor configuration, and the random-field model's validated range of 17-136 ks), say what it needs. Cover which spans (10 and 15 ks nulls were planned) and which arms (coherent Z1 and Z3; the orbit arm at a single segment; the stacked arm doesn't run). Say how the thresholds would be fitted and checked, with the validation rule fixed in advance. About 94 of the catalogue's 571 targets are below 17 ks; in v1.0 every row of theirs is UNUSABLE.
2. Price the nulls in billed core-h and files, from measured times.
3. Timing. The nulls must run on the final code: after the combined merge of lattice47 (the orbit-lattice fix changes short spans) and d109 (the S fix) is on main (D114). Prepare the jobs, but ask Alistair for his yes only after that merge.
The new thresholds come in as a separately registered stage after the tag, not in v1.0.
Post one report (board.sh post 38 needs-you FILE), and don't start a board wait. End with the rule-12 report.
