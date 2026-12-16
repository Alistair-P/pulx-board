# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 15, report seq 85 (done), 09:50
- two reports (09:24, 09:44): pre-switch check PASS (old products, both test versions 4/4); worktree groups A, B and 2 of 3 of C
  removed on Alistair's yes, branches kept; files 178,772 of 200,000. Next: B4 (627 files) once told G is accepted.
- for overseer: no plan step covers it; B4 and the ref worktree need a word
- read in full: yes
