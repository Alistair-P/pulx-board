# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 15, report seq 18 (needs-you), 10:02
- D70 in on d63 4fc4b3a (859/0/3): additive injections; M82 boresight reliable for 0206080101 only, the other 2 validation epochs flagged. Asks: keep the flagged epochs?, run 13 production epochs (~55 min login node)?, and the pilot sbatch (≤6 core-h) re-shown to Alistair. Self-reported deletion of one regenerated file without his OK.
- for overseer: NEEDS YOU items 1-2 not in the plan; new terminal ask (alert)
- read in full: yes
