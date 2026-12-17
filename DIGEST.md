# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 38, report seq 15 (DONE), 07:50
- null job 12572282 completed, 158.7 core-h; clamp (b) passes at 10 and 15 ks, count (a) fails; v1 unchanged, (b-low) is post-tag work.
- for overseer: scheduling (b-low) is for the board or Alistair; no plan step covers it
- read in full: yes

### 52, report seq 33 (NEEDS-YOU), 07:50
- two-part background pre-registered; D63 refusal built; correction: the B-at-source bias applies to all #61 products so far.
- for overseer: T1 diagnosis still waits for Alistair; no plan
- read in full: yes

### 61, report seq 1 (NEEDS-YOU), 07:50
- mosred lacks the D171 split; 13 Small Window targets need regenerating (~4-6 core-h) after a code port.
- for overseer: new terminal ask (the port); no plan
- read in full: yes
