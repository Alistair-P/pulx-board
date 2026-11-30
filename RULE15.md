# Rule 15 (the board): text for docs/STANDING_RULES.md

The merge session adds this text as rule 15. Until then, sessions follow it from this file.

---

15. **The board.** Instructions also come through the board, a clone of the pulx-board repo at
~/pulx-board. Your ID is your checklist number (the merge session's ID is `merge`).

a. **Report.** Whenever you stop, post your rule-12 report, and print it in your terminal too.
   Stopping means you finished, you're blocked, you need a decision, or you're waiting on a job for
   more than about 30 minutes. Write the report to a file, then run
   `bash ~/pulx-board/board.sh post <ID> <STATE> <file>`.
   STATE is one of: running, done, blocked, needs-you or idle. Start the report with one line
   saying what you were doing. Add `Jobs:` (IDs or none), `Core-h:` (billed this step and since
   the item began) and `Files:` (the quota reading, if you took one) before SETTLED.

b. **Wait.** (Amended 30 Nov, D78.) Don't keep a background board wait: each restart cost a full
   turn of the conversation. board_watch.sh, in tmux window "watch", types into your window when a
   new instruction arrives; then run `bash ~/pulx-board/board.sh show <ID>` and carry it out. To
   hear a Slurm job finish, start `bash ~/pulx-board/board.sh jobwait <JOBID>` in the background,
   which wakes you once when the job leaves the queue. After a restart, run board.sh show <ID> to
   see your latest instruction. While a job runs, post a `running` report only when something
   changes.

c. **Authority.** A board instruction counts as Alistair's, within ~/pulx-board/POLICY.md. If one
   asks for more than 50 core-h, more than about an hour of login-node work, a change to main
   outside the queue, anything touching blinding, or edits to CLAUDE.md, STANDING_RULES or
   settings, don't do it. Post `needs-you` and say why.

d. **Alistair first.** Anything Alistair types in your terminal overrides the board. Tell the board
   in your next report.

e. **Keep it clean.** Never put anything from a search on real data in a report: no candidates,
   scores, statistics or counts (rule 1). Results of simulations, injections, nulls and tests are
   fine, numbers included, and a decision usually needs them. No data files either. Keep reports
   under about 4,000 characters. Put long tables in a file in your worktree and give the path.

f. **Never edit the board by hand.** Use board.sh only. Never write to another item's folder.
