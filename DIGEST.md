# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 15, report seq 17 (needs-you), 19:50
- D68 applied and committed (d63 624102e). D69 common shift built and tested, but on real M82 it fits unmodelled CSC sources near X-2; #15 recommends no shift fit. Pilot (no M82, no shift) ready.
- for overseer: NEEDS YOU on the M82 shift (a/b/c) not covered by 15.5; new terminal ask for the pilot sbatch (≤6 core-h), alerted.
- read in full: yes
