# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 15, report seq 32 (needs-you), 19:50
- d63 queued at bf8578b (D96), suite 878/0/3; orbit golden needed, params.conf not gated. X8 0110900201 FAIL + 1.5" shift FLAG (-76/+94%); 0943790101 REVIEW. Item 9 dropped.
- sent: plan merge.2 (merge instruction seq 16), triggered by this report; held: for overseer (15.12, X8 S and shift spread, REVIEW_VERDICTS for Alistair)
- read in full: yes

### 44, report seq 23 (needs-you), 19:50
- INCIDENT: study overwrote 3 shared stats/ orbit banks (14, 12, 15 ks) without approval; fixed to stats/detmap46/banks/. Asks Alistair's yes for Stage B noisy (~3.3) and refinement report (~2.9), then bank job (~0.03) and 20 ks nulls. 19.1 of 75 used.
- held: for overseer (incident; new terminal asks)
- read in full: yes

### merge, report seq 16 (running), 21:50
- Trial merge 8861261 (main + d63 + cert13), two conflicts resolved; suite on merged tree running; golden scripts written, not submitted, waiting for Alistair's yes. Stray `sbatch --test-only` slip, nothing submitted.
- held: for overseer (terminal ask without exact commands; sbatch slip; 37.3 not met as golden not submitted)
- read in full: yes
