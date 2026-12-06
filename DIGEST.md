# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### merge, report seq 22 (needs-you), 17:50
- Trial 6e4022e = 51a81ea + fullrun37; suite 953/0/5. Six golden sbatch prepared (syn_b, real_b two passes, window_b, orbit_t1/t2, orbit_ref on ref-d109k), total cap 52 billed core-h (~30 measured). real_b's env override can't reach the real slot; pass (2) passes template_d109 to run().
- for overseer: merge.7 says its reports go to overseer; new terminal ask; cap 52 exceeds ~50.
- read in full: yes

### 27, report seq 14 (done), 17:50
- D152 written as REV. 14: O17, O19, O20, O22, P21, partner rule marked DECIDED; docs only, queued (59ea4b2). Nothing under NEEDS YOU.
- held: plan 27.2
- read in full: no
