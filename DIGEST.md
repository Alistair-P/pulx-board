# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 52, report seq 18 (needs-you), 17:26
- golden 3 of 4 running; g5areal 12534429 NODE_FAIL on m5008 (never ran), resubmit needs Alistair's yes
- step 5 re-priced ~10x from measured walls (comb-fill refine): N1 ~3,000 core-h, N1-short ~180, pilot ~53; options A/B/C, recommends A then B; nothing submitted
- for overseer: job failure, quote overrun, new terminal ask, step 5 route (Alistair)
- read in full: yes

### 56, report seq 3 (running), 17:13
- task 6 done (15.274, 0 core-h): occurrence per regime OK; wind-edge test power never reaches 0.8, so not feasible with this list
- for overseer: no plan step for task 7 (next per the session)
- read in full: yes
