# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 15, report seq 77 (needs-you), 11:50
- step D PASS, 0 departures (job 12562220, 1.38 core-h); step D2 sbatch (cap 2, expected 0.2-0.3) prepared, waits for Alistair's yes in its terminal
- for overseer: new terminal ask; no plan step
- read in full: yes

### 52, report seq 25 (blocked; also needs-you at 10:14), 11:50
- Alistair's terminal answers, 15 Dec: R1 for SW MOS yes; spreading on by default for FF/LW/SW (194c27f); yes to the N2-SW re-test, held for the D208 freeze
- for overseer: answers to record in DECISIONS.md; re-test needs the freeze lifted after #15's step F
- read in full: yes
