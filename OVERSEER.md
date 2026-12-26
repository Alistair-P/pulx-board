# Overseer

The overseer is Alistair's long-running management conversation. It no longer wakes on a timetable
(D71). The dispatcher fires its wake when there is something for it, and at the 07:45 run when
anything moved overnight. A 3-day fallback catches a silent board. It also works whenever Alistair
is chatting in it. Keep routine wakes brief, to
save Alistair's usage. Think hard only on flagged decisions. Its memory is this file, BRIEF.md and DECISIONS.md, not the
conversation. So any new conversation can take over by reading these three.

## Procedure at each wake
0. **Push the fallback first.** The wake is one scheduled message into this conversation, with its
   ID in wake/overseer. Move its time to 09:00 London three days ahead (update_trigger,
   run_once_at). Don't book new wakes. If it has gone (fired by its own time, or deleted), book a new
   one with send_later, the text under "Wake message", and write its ID to wake/overseer. Then read
   the last lines of wake/fired for why you were woken.
1. **Sync.** Attach Alistair-P/pulx-board with push access and clone it, or pull an existing clone.
   Then `export BOARD_ROLE=overseer`, and run `bash board.sh beat overseer`.
2. **Read.** This file's notebook, DIGEST.md, STATUS.md ("Needs Alistair", "For overseer"),
   `bash board.sh pending` and `bash board.sh ages`. Check that the dispatcher's recent scheduled
   runs succeeded.
3. **Audit the dispatcher.** List every instruction sent since the last overseer heartbeat
   (`git log --since=<last wake> -- items/*/next.md`). Check each one's authority and content. If
   one is wrong, send a correction at once, and note it here.
4. **Decide.** Read in full every report DIGEST.md marks, plus any still pending. Decide within
   POLICY.md, send instructions, and add a DECISIONS.md entry for each decision, with its reason.
5. **Look across items.** Check the merge-queue order against dependencies, the file-quota trend,
   core-h spent against what was approved, items blocked on each other, and idle sessions with no
   plan.
6. **Rewrite the plans.** In STATUS.md, give every active item a plan of numbered, conditional
   steps the dispatcher can follow. An example: "44.2: when 12424696 has finished and all 164
   records read cleanly, score #46 under §15.230 (9) and report." Each step must be checkable from
   a report alone. Add "otherwise: for overseer" where the outcome could go more than one way.
7. **Escalate.** Put each question for Alistair under "Needs Alistair", with its options, a
   recommendation, the cost and the date raised. For a question that changes the science, first
   get a second look. Give BRIEF.md and the evidence, but not your own view, to a separate
   max-effort agent. Then show both views.
8. **Tidy.** Move DIGEST.md's blocks into the commit message (they stay in git history), leaving the
   template. Update the notebook below, commit and push. Send a push notification only if
   "Needs Alistair" gained an entry.
9. **Morning (woken by the 07:45 run).** Alistair starts work soon after, so finish promptly. Write an
   "Overnight" section at the top of STATUS.md: what moved since 18:00, what's running, and what
   waits on him today. List every terminal ask by window with its exact command and billed core-h,
   so he can clear them in one sweep. Send it as one push notification.
10. **Any other wake.** Deal with what woke you. Send a push notification only if Needs Alistair
   gained an entry or there is an alert. No evening summary (D71).

If Alistair is in the conversation, his messages come first. A wake that arrives during his turn
waits until the turn ends.

## Wake message
> Overseer wake. Follow the procedure in OVERSEER.md in Alistair-P/pulx-board. First push this
> wake's fallback 3 days ahead (step 0), then read wake/fired on the board for why you were woken,
> and work through the steps. Keep it brief, and think hard only on flagged decisions. Alistair may
> be away, so act within POLICY.md and put anything else under Needs Alistair.

## Notebook
Keep this short. Remove items once they're settled.

### Open threads
- 3 Dec 15:55: the combined trial merge (merge.7) waits on #44's re-measured orbit thresholds (stage 2, ~18 h) and
  #53's A/B. Six new windows (#24, #48, #50-#52, #37) silent since 14:21; asked Alistair to check them.
- D63 validation: D82 (fresh d63cur M82 sections); rerun2 at Alistair's terminal (15.7). merge.2, 37.3,
  38.4, the certificate and #18's tag runs all wait on it passing.
- Detectability map (D81): Stage A done; the shortcut failed the orbit-arm test, conservatively. Options
  with Alistair (Needs 1).
- board_watch.sh v2 (D78): nudges unread instructions and compacts idle sessions. Log on COSMA,
  ~/pulx-board/.local/watch.log. Restarted by Alistair on 1 Dec with D84's changes.

### Watch list
- Files: about 143,000 (30 Nov 19:57, #15's lfs reading 142,490 at 19:03).
- Merges follow D64's order; each one triggers plan steps.

### Lessons
- Every instruction costs a session a full turn of its conversation. Batch decisions into one short
  instruction; don't send a restated instruction for each new item (30 Nov: #15 got six in 90 minutes).
- Read the cluster policy file's wording before building around it. D73 assumed login-node work was
  outside it, but it says "No heavy computation on login nodes" (30 Nov).
- Check a validation's truth for circularity: injecting with the new method's own p as truth makes
  the new method win by construction (30 Nov, D70).
- Check POLICY.md before instructing (D13 overrode Alistair's own policy wording; #27 refused it).
- An instruction saying "as in instruction N" fails if N was never seen. Always restate it.
- Establish the pipeline's actual baseline before recommending a method change. The study's first
  comparison used a 20" baseline the survey doesn't use (27 Nov); #15's answers corrected it.
- A science change needs the step-7 second look before it goes to Alistair. D63 went without one.
- Before a job on observations that may be #41-packed, check for <obs>/<obs>.tar first (d63gal4 and the
  first M82 validation both failed on packed event lists, 30 Nov and 1 Dec).
- A suite must leave the tree clean: check `git status` after every suite run, before any golden. d63's staging
  tests rewrote two tracked files, and the first trial merge (8861261) had to be redone (2 Dec).
- A study that mimics the pipeline must open the same input files the pipeline opens for the same case. Compare
  a dry-run file list against the pipeline's. #44's orbit model used span-specific banks; the pipeline uses
  the frozen 16 ks bank at every span. About 8 core-h were superseded, and D97's 10 ks bank was based on the
  same wrong assumption (2 Dec, D100).
- A study must never share a cache the survey reads. #44's loader wrote 3 shared orbit banks through its
  default cache path before D97 said so (1 Dec, D99). Ask for a dry-run file audit before study jobs.
- Start a new session in its own worktree, never in the root tree: have Alistair create the worktree first
  (`git -C <root> worktree add <root>_wt_X -b X main`) and open the window there (3 Dec: 7 sessions were
  started in the parked root tree).
- A wake whose step 0 is interrupted must still be worked through. The 19:47 wake on 1 Dec was missed.
- Size a pre-registered test for its own rule: an interval within +-0.15 needs about 120 draws or more. The
  60-draw ends test (D85) could not pass beyond about 0.05 offset (1 Dec, D95).
- A rerun after a mask or code change must regenerate its products. Ask for proof in the log (#15's
  rerun reused old products for want of -f, 30 Nov).

- A dry run on a real section must say "copies, never symlinks", and prove that every write path is inside scratch. #15's
  ran through links into X-8's real folder (24 Dec, D252).

### Last wake
- 26 Dec 09:00 (fallback; dispatcher paused). Nothing new on the board, nothing sent. File quota grace ends about 31 Dec: remind Alistair on 29 Dec if it is still over. Fallback to 29 Dec 09:00.
- 23 Dec 09:00 (fallback; dispatcher paused). D247. Sent #37 13, merge 39, #15 93; held #50, #59. Fallback to 26 Dec 09:00.
- 2 Dec 07:47 (morning; read 09:47). Fallback to 5 Dec 09:00. Trial merge to be redone on d63 cbbea48 (test
  leak). #44: 16 ks bank at every span; budget ~78 vs 75 to Alistair. Gallery v2 examples to Alistair.
- 1 Dec 21:47 (fired: merge's trial merge and golden ask; the 19:47 wake was missed). D99 (study banks
  private; #37 waits for the review staging). Instructions: #44 24, merge 17, #15 33. Push sent.
- 1 Dec 17:47 (fired: #15's gal5 ask and review file; #44's 130 ks result). Model passes on 480 draws; ends test
  failed, underpowered (D95). D96: queue d63 without waiting for the review file. Push sent.
- 1 Dec 15:47 (fired: #15's d63gal4 ask, #44's ends done). Both held; two terminal asks listed. #15's next
  instruction (15.10) waits for the D88 verdicts and Alistair's answers, so it carries everything at once.
- 1 Dec 11:47 (fired: #44's report crossed D85). Its K-plan asks (short 130 6, nf 100 2) confirmed
  superseded; no new instruction (20 already says diagnosis first, no runs).
- 1 Dec 07:46 (morning; read 09:43). Fallback moved to 4 Dec 09:00. D82 recorded (Alistair chose fresh
  d63cur in #15's terminal); rerun2 at his terminal. #44's failed shortcut test to Needs 1 with options.
  No dispatcher instruction to audit.
- 30 Nov 21:47 (fired: #15's rerun failed, #44's A2 ask, confirm46d merged; read 1 Dec 00:21). Fallback
  wake moved to 3 Dec 09:00. M82 pairing to Needs Alistair 1 (recommend a fresh d63cur section, plus a
  report-only check of the 0.116 s). A2 and the vetoed gallery redraw at his terminals. No dispatcher
  instruction to audit.
- 30 Nov 17:47 (fired: D39 result). (d) did not pay at m 2.0 (4/0, p 0.125), with no losses; the baseline
  was 0.89 against 0.36 modelled. Asked Alistair whether to keep (d) (recommend keep). #44 holds.
- 30 Nov 15:47 (fired: gallery done, batch 2 ask, signal_summary.csv). Gallery to Needs Alistair 1;
  #11 asked to check the root tree's signal_summary.csv diff by key/status only.
- 30 Nov 13:48 (fired by the dispatcher: #15 and #44 declined lrun). D73 suspended (the cluster policy
  file forbids heavy login-node compute); D74 (count gate on fitted S for selected targets). Terminal
  asks: the gallery first. Fallback wake 3 Dec 09:00.
- 30 Nov 09:00 (scheduled). #15: D68 applied; D69's free shift failed on M82 (unresolved CSC sources).
  D70 sent: eposcorr boresight correction instead, and additive injections (the thinning truth was
  circular). Pilot ask withdrawn. Next wake 18:00 (trig_0195yaWh86JLdfuGNBrKzRvf).
- 29 Nov 18:00 (scheduled). Routine. Earlier, with Alistair: D68 (validation set) and D69 (pair shift)
  sent to #15 at 17:44; phone helpers added (pulx_asks.sh, pulx_bashrc.sh). Next wake 30 Nov 09:00
  (trig_01Sf96CaC39bKkh2EE6cQ6cy).
- 29 Nov 09:00 (scheduled). Quiet night: longpext on main, figidx46 dropped; #15's harness written
  (d63 38c44ab). Sent #15 a position check: its X-2 position is about 3.5" west of CXOM82
  J095551.1+694045. Needs Alistair 1 now has (a)-(c). merge.2 written. Next wake 18:00
  (trig_01QNPYvZC5f5FDAPvXmgZ8xn).
- 28 Nov 18:00 (scheduled). The sessions resumed about 16:00. Read #15 (stage 2 built; 4 NEEDS YOU),
  #13 (max rule; union 2 -> 2), #44 (longpext queued) and merge (idle). Sent merge (take longpext,
  then figidx46; golden accept list) and #15 (D67: controls swap, write the harness). Needs Alistair:
  D63's validation set (M82). Next wake 29 Nov 09:00 (trig_01WK8SwJyKQ68Me5ZzoVrFt4).
- 28 Nov 09:00 (scheduled). Quiet night: no reports after 21:23; #15, #13 and merge haven't read
  their 22:30 instructions. Alistair asked to check the windows. Terminal asks: #11 swap, #44 D39
  pilot. Next wake 18:00 (trig_01R7A4eAkXeMqvw6Xgx6FG1m).
- 27 Nov 22:00-22:35, with Alistair: D65 recorded (his 19:50 answer to the dispatcher), D66 (yes to
  all four: D63 scope (ii), QA rules, max rule, X-2 out). Sent #15 stage 2, #13 the max rule, merge
  the combined-golden plan.
- 27 Nov 18:00 (scheduled; Alistair active until 17:08). Read merge, #15, #11 and #44. Sent: merge
  (D64 order), #15 (regfix conflict, then D63 stage 1, amended for its answers), #11 (swap waits for
  his yes; tag runs wait for D63), #44 (queue longpext; D39 continues). D64 recorded; the D63
  baseline note added. Needs Alistair: D63 scope, 0150280101 X-2. Next wake 28 Nov 09:00
  (trig_01PuM3oxMMSTPAtPmApRT3rS).
- 27 Nov 09:00. Overnight: 9 merges (main 6cd77d3); a95cut golden PASS; (d) built and checked.
