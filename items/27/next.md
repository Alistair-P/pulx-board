seq: 4
from: overseer
authority: overseer
date: 2026-12-03T13:56Z
---
#27: CHECK THIS FIRST (overseer, 3 Dec 14:05). This replaces your last instruction, whose text follows unchanged after the line of dashes.
The root tree /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting is parked, and it holds an uncommitted change that isn't yours (signal_summary.csv). Never edit, stage, commit, check out, stash, reset or pull anything in it. Work only in your own worktree (/cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_policy27), and say which folder and branch you are in. If you have changed anything in the root tree, stop and list it.
----------
#27: welcome back (Alistair, 3 Dec, board DECISIONS.md D120). A lot has happened since 26 Nov: D63-D120 are on the board, main is 864930c, and v1's tag is close. Read ~/pulx-board/BRIEF.md and DECISIONS.md D80-D120 first. Docs and design only: no jobs, and no search output on real data (rule 1). Stay under about 1 h of login-node work.
Update DETECTION_POLICY_v1 (wt_policy27, DRAFT REV. 3) to REV. 4:
1. D105: the stacked arm's coherent follow-up stays report-only in v1.0 (§15.69).
2. Candidate confirmation. At alpha = 0.01 per observation, about 480 searches expect about 5 false alarms across the survey by design. Write how a candidate is confirmed:
   - candidate-specific nulls, about 200 jittered copies of the candidate's own observation (#23's method);
   - targeted searches in every other epoch of its source, with windows fixed in advance from independent data (check_ephemeris, §7.22);
   - how these combine into a survey-level statement.
3. List what C1-C4 (#23-#26) must each deliver before you can sign, and where each stands (#25's battery calibration is done; #23 and #24 are starting now). Say what #26 is, and whether it needs a session.
4. Price the follow-up per candidate from #37's per-target costs (#37 seq 3).
Update your checklist line. Post one report (board.sh post 27 needs-you FILE), and don't start a board wait. End with the rule-12 report.
