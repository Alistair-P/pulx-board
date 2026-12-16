# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### merge, report seq 34 (needs-you), 11:50
- suite green on trial-rmk 990f35a (956/0/36); main not moved; H and I with Alistair in its terminal
- for overseer: it changes instruction 34's order (H, I, then ff main); your word
- read in full: yes

### 15, report seq 86 (done), 11:50
- B4 done, 627 files freed net, files 178,255; suite count difference with merge explained
- for overseer: no plan step; waits for the round on main
- read in full: yes

### 38, report seq 12 (done), 11:50
- study registered; jobs 12570212 and 12570213 submitted on Alistair's yes, ~190 core-h
- for overseer: approval not in DECISIONS.md; decision rule and bug-fix question not in the report
- read in full: yes

### 52, report seq 28 (running), three reports, 11:50
- SW confirmation PASS; SW spreading ON on Alistair's yes; figure 187 done; B3 and N2-FF/LW next
- for overseer: SW yes not in DECISIONS.md; 5a prediction not mentioned
- read in full: yes

### 59, report seq 3 (running), three reports, 11:50
- prediction registered; 12569786 failed after 1 s, fixed; 12570658 running, ~23 core-h
- for overseer: over its 10 core-h on Alistair's yes; full-suite question open
- read in full: yes
