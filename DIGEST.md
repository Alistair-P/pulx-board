# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### merge, report seq 14 (idle), 19:30
- wt_merge's stale docs/STANDING_RULES.md restored on Alistair's yes; tree clean at 5a31e98 with D78 text. Notes other worktrees that had main checked out may have the same stale index (unchecked).
- held: running (report answers seq 14; seq 15, confirm46d next, was sent 19:29)
- read in full: no
