# Who may decide what

There are three levels. When you are unsure which level a decision belongs to, pass it up one level.

## Dispatcher (hourly scheduled run)

It may:
1. Send a step that is written in the item's plan in STATUS.md, when the report shows the plan's
   condition is met. Copy the step's wording. Its authority is the plan step, for example `plan 44.2`.
2. Re-send the current instruction if a session says it lost it (authority `resend`).
3. Ask a session to re-post a report that is cut off, garbled or missing the rule-12 sections
   (authority `format`).
4. Do nothing (`board.sh hold`) when a session reports progress and its plan says to wait.

It may not do anything else. It never answers a NEEDS YOU item unless the plan answers it
explicitly. Everything else goes under "For overseer" in STATUS.md, untouched.

## Sessions themselves (D57, D59)
A session may decide on its own a job of up to 10 core-h billed, if it's inside its item's approved
scope, priced first (rule 7), and keeps the file count under 194,000. Alistair still says yes to
every sbatch in the terminal (D59, below), so the session then asks him there.

## Overseer (management conversation, twice a day)

It may do these, each with a DECISIONS.md entry that gives the reason:
1. Choose between options a session offers, when the choice is technical and doesn't change the
   science. That covers implementation, order of work, tooling, tests and docs.
2. Approve compute from 10 to 50 core-h billed, and up to about an hour of login-node work, per
   step, within what the item is already meant to do (D57). The overseer can't run anything on COSMA,
   so the session submits once the board approves.
3. Order the merge queue within the agreed order, and tell a session to queue or not.
4. Approve fixes for bugs. After the v1.0 tag, only bug fixes may touch the search layer (rule 11).
5. Write and revise plans, and correct or withdraw any dispatcher instruction.
6. Apply the file-quota rules, including the #16 batch cap.
7. Answer a session's NEEDS YOU items that fall inside these limits.

## Alistair only ("Needs Alistair")

- More than 50 core-h billed, or more than about an hour of login-node work, in one step. Also any
  run that would exceed the price he approved.
- Anything that changes the science. That covers thresholds, β or the weights, the arms, sample and
  inclusion cuts, validation and decision rules, ADOPTED lines, and the detection policy (#27).
- Anything touching blinding (rule 1) or unblinding.
- Changes to main outside the merge queue, and tagging v1.0.
- Edits to CLAUDE.md, STANDING_RULES, settings or permissions in z_sq_weighting. Even when
  DECISIONS.md records his approval, Alistair confirms these in that session's own terminal,
  because rule 15c makes a session refuse them from the board.
- Deleting data, ODFs, worktrees or branches. Downloads from the XSA beyond a list he approved.
- Starting a new checklist item or session.
- Anything a session addresses to Alistair by name, and his own items.

## Jobs and deletions (cluster policy, 27 Nov; accepted by Alistair, D59)
On COSMA, every `sbatch` and every deletion now needs Alistair's own yes in that session's terminal,
for the exact command shown. A board instruction can approve a job's price and scope. The session
then prepares the exact command and asks him in its terminal. The overseer lists these waiting asks
under "Waiting at your terminals" in STATUS.md. Never ask a session to get around this.
When a session is waiting for his yes, its report says so under NEEDS YOU, with the exact command
and its billed core-h. The dispatcher lists it and alerts him.

## Login-node runs (D73, Alistair, 30 Nov) — SUSPENDED
Suspended 30 Nov 13:50. The cluster's policy file (/etc/claude-code/CLAUDE.md) says "No heavy
computation on login nodes. Only small scripts and tests. If a step needs real compute, stop and
report", and it wins. #15 and #44 rightly declined. This section applies only once the admins change
that file. Until then, real compute goes through sbatch on Alistair's yes.
The admins' guidance is under a quarter of a login node (login7c has 28 cores). Alistair's rule:
sessions may run a computation on the login node without asking, but only through
`python3 ~/pulx-board/lrun.py run --item ID --name NAME --cores N --hours H -- CMD`.
- The cap is 3 cores for the whole account on that node, counting what the account is really using.
  The limit is 2 hours a run (6 core-h). lrun enforces both, and stops a run at its declared hours.
- Declare honest hours. Waiting runs start shortest first, so a quick job lets its session carry on.
  A run's priority rises while it waits, so a long run still starts.
- Work that won't fit goes to Slurm, on Alistair's yes. A session may give it a head start under lrun
  first (a pilot or a first chunk), and say so.
- Never inside lrun: sbatch, srun, salloc or deletions (the rule above still applies; lrun refuses
  them).
- Report lrun runs under Jobs and Core-h like any other run.
- Short interactive work (a test, a quick check) needs no lrun. Anything unattended for more than
  a few minutes uses it.

## Waking sessions (D78, 30 Nov)
Sessions keep no background `board.sh wait`. board_watch.sh types into an idle session's window when an
instruction arrives, and compacts sessions that have gone idle after a report. To hear a Slurm job end, a
session runs `board.sh jobwait JOBID` in the background. Instructions should be few and short: batch
decisions into one instruction, because every instruction is a full turn of that session's conversation.

## Every instruction
- Names its authority. Covers one item. Plain text, under about 4,000 characters.
- Refers to files by their COSMA path; never pastes data.
- Never asks for anything rule 15 lets a session refuse.
- A session sees only its latest instruction. If you send one before the previous one was
  answered, the new one must repeat everything still needed from the previous one.
- Ends with "Update your checklist line, and end with the rule-12 report." when work is asked for.
