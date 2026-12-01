# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 44, report seq 19 (NEEDS-YOU), 11:50
- Short-period check and Stage B designed, rules committed (15.236 (7)(i)-(j), a68f6a7); asks Alistair's yes to sbatch short 130 6 (~13 core-h) and nf 100 2 (~3.4 core-h).
- for overseer: answers seq 19, crossed instruction 20 (D85 replaces the fitted K); terminal asks look superseded
- read in full: yes
