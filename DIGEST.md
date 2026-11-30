# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 15, report seq 20 (needs-you), 13:50
- D72 gallery job built and 2-target tested, not run; declined lrun citing the cluster policy file; fixed its own preprocess.sh bug (suite 860/0/3).
- for overseer: 4 NEEDS YOU (gallery sbatch, pilot sbatch, delete test folders, count-check rule); new terminal ask (alert)
- read in full: yes

### 44, report seq 16 (needs-you), 13:50
- D39 pilot not moved to lrun (STANDING_RULES 15c and cluster policy); sbatch ask stands; longpext merged at 0a712cc.
- for overseer: D73 vs 15c/cluster policy; pilot sbatch at Alistair's terminal
- read in full: yes
