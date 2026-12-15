# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->
### 15, report seq 78 (blocked), 13:50
- D2 PASS (job 12563217, 0.20 core-h; template byte-identical). Freeze-breach flag on #52's job withdrawn. Step E ready, not run; waits for the board's word that 12563256 has ended, and Alistair's layout choice and yes. Files 189,007.
- for overseer: no plan step; release of E and F under D211, and a new terminal ask
- read in full: yes

### 52, report seq 27 (needs-you), 13:50
- N2-SW re-test ended (job 12563256, 2.3 core-h). Rule L passes; rule K fails at first pass in 0.21-1.7 Hz on both targets. Likely cause: R1's sweep normalisation, which biases spread sweeps low (FF, LW too).
- for overseer: two questions for Alistair (spreading default OFF; fix and fresh re-test), no plan step
- read in full: yes

