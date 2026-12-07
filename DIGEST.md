# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### merge, report seq 24 (done), 21:46
- Main final at 88e7d95: D158 round, d109study and params103 merged; suite 907/0/36; orbit refreeze done; gc done.
- Certified inputs changed for #13 and #37; root tree still detached (uncommitted signal_summary.csv).
- for overseer: merge.9 says the overseer tells #15 main is final
- read in full: yes

### 24, report seq 8 (needs-you), 21:46
- Open-band D2 flag calibrated in 8 of 9 cells (1.60 core-h); B0 ordinary at 10 ks fails (2.66% vs 2%).
- Asks (i) state that cell uncalibrated (recommended) or (ii) adopt cut 1.775.
- for overseer: NEEDS YOU; 27.3 trigger met but held, since #27's table depends on the answer
- read in full: yes

### 52, report seq 6 (needs-you), 21:46
- Step-1 rerun PASSED (12514773, 1.66 core-h); mos1 queued c4a3155. Small Window B uncertain up to ~x2.
- Asks agreement on a particle/sky background split for step 3; task 2 of instruction 6 not reported.
- for overseer: NEEDS YOU
- read in full: yes

### 55, report seq 2 (needs-you), 21:46
- Tasks 1-2 done, task 3 pre-registered; pilot sbatch (cap 0.75, ~0.1 core-h) waits for Alistair's yes.
- Report quotes a real-data search Z^2 value (blinding rule 1 check).
- for overseer: terminal ask (listed), rule check
- read in full: yes

### 56, report seq 1 (idle), 21:46
- Task 1 literature done from abstracts (15.252, 7ce2217).
- Asks full-text lookups and acceptance of wt_item56/item56 in place of wt_dips56.
- for overseer: NEEDS YOU
- read in full: yes
