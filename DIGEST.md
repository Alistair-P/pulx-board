# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 15, report seq 58 (needs-you), 13:50
- Re-make step 1 done (job 12518217, 0.3 core-h; ~0.9 core-h with the failed run). Gallery v2 (59 PNGs) ready; QA has REVIEW and FAIL cases, details on COSMA.
- NEEDS YOU: Alistair's gallery verdicts (D93). 2 unneeded neighbour files restored and kept; deletion is his call. Step 2 after the verdicts.
- for overseer: plan 15.28 sends its reports to the overseer; verdicts go to Alistair (listed under Waiting at your terminals).
- read in full: yes

### 52, report seq 9 (needs-you), 13:50
- Route (A) MOS classifier built (tests 5/5); J1, J2 PASS; J3 eta FAIL on M51 ULX-7 at B x0.5 / x2 (faint source). M51 wing excess: two candidate causes, untested.
- NEEDS YOU: board's call on J3 (accept as a cost, tighter B, or another rule) and OK for a post-hoc 0.2-2 / 2-10 keV wing split compared with pn.
- for overseer: no plan for #52; a pre-registered check failed.
- read in full: yes

### 56, report seq 3 (running), 13:50
- Task 4 pilot submitted on Alistair's yes: job 12518242, cap 10 core-h, synthetic only. Next: jobwait, judge A3/A4, report, then task 5.
- for overseer: no plan for #56 to hold on; terminal ask removed from Waiting at your terminals.
- read in full: no
