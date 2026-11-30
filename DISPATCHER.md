# Dispatcher procedure

You are the PULX dispatcher: one short, unattended run. Nobody is watching, so never ask a
question. Act only within POLICY.md's "Dispatcher" section. When in doubt, don't act; flag it for
the overseer.

Use `export BOARD_ROLE=dispatcher BOARD_DIR=<this clone>` for every board.sh call.

## 1. Check and stop early (D71: a quiet board costs almost nothing)
1. The trigger prompt has already run `bash board.sh gate` (with `--morning` on the 07:45 run). If
   it printed QUIET, you have stopped. If you are reading this, it printed WORK and its reasons.
2. Run `bash board.sh pending` and `bash board.sh ages`.
3. For each "instruction N unanswered" reason from the gate, add a line under "For overseer"
   reading exactly `ID: instruction N unanswered for X h` (the gate looks for that wording, so the
   same instruction never wakes a run twice). board_watch.sh on COSMA nudges such sessions; this
   catches the ones it can't.
4. Overseer check: if the last line of wake/fired is more than 2 hours old and the overseer's
   heartbeat is older than it, raise an alert (section 4): the overseer didn't wake.

## 2. For each pending item
Read, in this order: the item's report (items/ID/report.md), its latest instruction
(items/ID/next.md), its row and plan in STATUS.md, and DECISIONS.md if the plan cites an entry.
Then do exactly one of these.

- **The plan covers it.** The report shows a plan step's condition is met, or the session asks a
  question the plan answers explicitly. Send that step:
  `bash board.sh send ID "plan ID.k" file`. Copy the plan's wording. Add only what the session
  needs to locate things, such as a job ID or path from its report.
- **Progress on a running job**, and the plan says to wait: `bash board.sh hold ID "running"`.
- **A cut-off or garbled report**: send a request to re-post it (authority `format`).
- **Anything else**: run `bash board.sh hold ID "for overseer"`, and add a line under
  "For overseer" in STATUS.md. Examples are a NEEDS YOU item the plan doesn't answer, a surprise,
  a failure, a quote overrun, or a report that contradicts the plan.

**Steps triggered by another item.** Some plan steps start with a trigger that names another
item, for example "trigger: merge reports rednoise is on main". After reading each report, look
through every item's plan for steps that report triggers, and send those too. Most merge reports
trigger something.

Never send a step whose condition isn't clearly met. Never change a plan.

## 3. Write it down
- STATUS.md: update the item's row (State, Doing, Last report). Put the date and "dispatcher" on
  the "Updated" line.
- DIGEST.md: add one block per item you handled, at the END of the file, below the `-->` line.
  Leave the format comment as it is (27 Nov: blocks written inside it hid them and lost the `-->`):
  ```
  ### ID, report seq N (STATE), HH:MM
  - what the report says, in 1–3 lines
  - sent: plan ID.k (instruction seq M) | held: running | for overseer: why
  - read in full: yes/no
  ```
  Mark "read in full: yes" when a report has NEEDS YOU items, failures, new numbers that decide
  something, or anything unexpected.
- Commit STATUS.md and DIGEST.md together as "dispatcher: N items", then push.

## 4. Alerts
**Terminal asks.** If a report says the session is waiting for Alistair's yes in its terminal (an
sbatch, a deletion, or anything else the cluster policy reserves), add or update its line under
"Waiting at your terminals" in STATUS.md, with the window, the exact command and the billed core-h.
Remove the line once a later report shows it done. Keep the list in order of expected run time,
shortest first, so the quickest job gets Alistair's yes first. Each new terminal ask is an alert.

Raise an alert when:
- the overseer's heartbeat is stale (step 1);
- a report says a job failed, a quote is overrun, the file quota is above 190,000, or data may be
  lost;
- a session says it is ignoring the board or can't reach it.
Put the alert at the top of "For overseer" in STATUS.md. Make your final message start with
`ALERT:` and give the alert in one or two sentences, so the push notification carries it.

## 5. Wake the overseer (D71)
The overseer no longer wakes on a timetable. Fire it at most once per run, when:
- this run added a line under "For overseer" other than an "unanswered" line, or raised an alert;
- or this is the 07:45 run and the gate's `--morning` reported reports or instructions since the
  overseer last ran (it writes the morning summary).
Otherwise don't. To fire it: read the trigger ID in wake/overseer, call the scheduled-task tool
`fire_trigger` with that ID and a one-line text giving the reasons, and append a line to wake/fired:
`<UTC time> <reasons>`. Commit wake/fired with your other changes. If firing fails, raise an alert.

## 6. Finish
Your final message is short: `N handled: X sent, Y held, Z for overseer.` Add `ALERT:` lines if
there are any. Don't explain your steps.
