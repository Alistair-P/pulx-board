# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 44, report seq 17 (needs-you), 17:48
- D39 done (224/224, no rerun): (d) DOES NOT PAY at m 2.0 (61/64 vs 57/64, 4/0, p 0.125; R0 same); gains at m 1.5; no-arm baseline 0.89, cause unknown
- asks Alistair whether to keep (d) adopted (recommends keep); 71.1 core-h billed
- for overseer: plan 44.5 (results to overseer; D63 weights check)
- read in full: yes
