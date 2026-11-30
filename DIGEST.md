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

### 15, report seq 27 (needs-you), 19:57
- Validation rerun 12478395 FAILED: controls reused old products (no -f; fixed in 88b52df/6a56954); 3 M82 pairs unpairable (0.116 s time-axis offset between production and d63new sections).
- Asks Alistair: fresh [obsid:d63cur] M82 section (changes D68/D70 pairing), then one priced rerun; vetoed gallery redraw with him.
- for overseer: job failure (ALERT) and science NEEDS YOU
- read in full: yes

### 44, report seq 19 (needs-you), 20:10
- Stage A1 done (12478396, 100/100 noise-free draws, 4.6 core-h); per-arm rho summary in report; test lambdas fixed by committed rule (f62e3b1).
- Stage A2 repriced ~12-14 core-h (cap 32), asked of Alistair in the terminal.
- for overseer: new terminal ask, no plan step for it
- read in full: yes

### merge, report seq 15 (idle), 20:04
- confirm46d (da33b61) on main at 07f8d27; suite 829/0/3; validation_check 182/182; wt_merge clean.
- held: merge.1 (waits for merge.2; no plan step triggered). Asks that #44 be told confirm46d merged.
- read in full: no
