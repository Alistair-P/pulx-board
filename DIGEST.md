# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### merge, report seq 33 (done), 07:50
- G report reposted in the board's format (instruction 33 step 1): (a), (b), (d), (e) and (c') pass; (c) failed as written, accepted by Alistair. Main f758bf9, nothing merged; step 2 not mentioned. Files 190,579 (over 190,000).
- for overseer: no plan step; step 2's status is unclear, and the file count is over the alert line
- read in full: yes
