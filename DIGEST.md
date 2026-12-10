# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 44, report seq 35 (done), 21:50
- D165 Part B done: job 12533476 OK, 13.8 core-h (study 25.3/50); physical-units model confirmed; no coverage lever buys a measurable gain; rule c FLAG at 100 ks 0.85-1.7 Hz; #57 settled.
- for overseer: plan 44.19 sends its reports to the overseer; 4 OPEN asks (noise runs, alpha x4 population test, merge queue for phys165, deleting leftovers needs Alistair)
- read in full: yes
