# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 15, report seq 73 (needs-you), 21:35
- Stage A job 12551805 PASS (template moves <= 0.11 sigma; known-PULX table 0/28 > 2 sigma). M51 sensitivity job failed twice (selection, then SyntaxError); fixed 5ea4831; rerun <= 0.5 core-h waits on Alistair's yes. Stray files deleted with his yes.
- for overseer: job failure (ALERT), new terminal ask, no plan step covers it
- read in full: yes

### 52, report seq 21 (needs-you), 21:44
- J1 N2-SW pilot 12551827 PASS (0.68 core-h, 5 CPUs billed). J2 submit_mos5_N2.sh priced (cap 16, ~3-4 core-h), waits on Alistair's yes. SW line, bin rule and seal deviation still his.
- for overseer: new terminal ask, no plan step covers it
- read in full: yes
