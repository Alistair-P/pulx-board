# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 38, report seq 9 (needs-you), 13:50
- D185 diagnosis: the 10 ks Z3 octave-5 excess is not a line (maxima uniform, no common F); cause is the refine's fixed +/-4 res fdot width, 16x/8x the sweep's at 10/15 ks, not counted in rf_model's N. Supports holding Z3 at 10-15 ks; Z1 j4-j5 same mechanism, weaker.
- for overseer: NEEDS YOU (Alistair's adoption choice; optional 17-20 ks refine-gain check); no plan step
- read in full: yes
