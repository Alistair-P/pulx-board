# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 15, report seq 16 (needs-you), 09:09
- X-2 position for --m82-src x2 corrected to CSC 2.1 2CXO J095550.9+694045 (148.96247 +69.67916, d63 b2bcf24); old value was a blend 3.35" from X-2. Today's src is 1.25-6.54" from it (median 3.37"). Nothing run; set not regenerated.
- held: plan 15.5 (offset over 1" but no new question; NEEDS YOU 1-4 unchanged, all with Alistair)
- read in full: yes
