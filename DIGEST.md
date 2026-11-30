# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 11, report seq 12 (idle), 15:50
- Alistair accepted RA_OBJ barycentring for the X-2 bare in its terminal; recorded 15.235 (11). Tag runs wait for D63.
- for overseer: report outside 11.2/11.3; #11 swap terminal ask may be stale
- read in full: yes

### 15, report seq 21 (needs-you), 15:50
- D63 gallery complete (94/94, 12476071, 0.86 core-h); 5 batch-1 verdicts changed; 1 selected tag not converged. Pilot 12476986 submitted; batch 2 downloads started (Alistair's terminal request).
- for overseer: new NEEDS YOU (batch 2 seed+prep array, ~17 core-h, at Alistair's terminal); not covered by plan
- read in full: yes

### 44, report seq 16 (running), 15:50
- D39 main run 12476987 submitted on Alistair's yes, 8 tasks running, cap 96 core-h (54-68 expected).
- held: running (44.5)
- read in full: no

### merge, report seq 13 (idle), 15:50
- targets18 on main (77769fa), suite 829/0/3. Root tree's signal_summary.csv has uncommitted changes; left untouched, root tree detached at 0a712cc.
- for overseer: uncommitted tracked file needs a decision (#18/Alistair); no plan steps triggered
- read in full: yes
