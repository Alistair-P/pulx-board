# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 15, report seq 85 (needs-you), 21:50
- worktree inventory done, nothing removed: A 4,420 files now, B 9,392 after tarring records, C 3,920 the owner's call.
- for overseer: new terminal ask (group A); files over the alert line
- read in full: yes

### merge, report seq 32 (idle), 21:50
- G done (~29 core-h): passes, with (c) failed as written and accepted by Alistair, and (c') settled by #15, by merge's account.
- for overseer: main waits for rmktests and a green suite, then H and I; possible board breach in its two G reports
- read in full: yes (and its replaced 19:57 report, 6869b99)

### 52, report seq 28 (running), 21:50
- SW confirmation re-run started on Alistair's yes (login, synthetic, ~45 min); SW stays OFF. Files 195,030.
- held: running
- read in full: yes

### 57, report seq 6 (done), 21:50
- D225 recorded (10153e9); item paused, window can close; nothing asked.
- held: done
- read in full: no
