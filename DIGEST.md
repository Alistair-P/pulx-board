# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 15, report seq 49 (needs-you), 11:22
- c_st job 12502581 done (3.0 core-h): c_st = 0.624, 1.17 x stand-in; (c') registered in 15.229 (56). The 1 stacked change stays beyond 4 x RMS (4.7-5.4 x); null tails heavy.
- for overseer: NEEDS YOU (Alistair) on the stacked margin (keep, or re-rule to a null quantile); no plan step
- read in full: yes

### 37, report seq 5 (running), 09:49
- Alistair said yes; pilot jobs 12502582, 12502583, 12502585 running (cap 216, exp. 75-115); 136 ks search up to ~30 h.
- for overseer: plan 37.5 says its report goes to the overseer; terminal ask done
- read in full: yes

### 27, report seq 11 (needs-you), 09:56
- REV. 10 with D145's p2 rescaling written, docs only, queued (policy27 03bf686). NEEDS YOU only the open 20,000 / ~40,000 budget.
- for overseer: plan 27.2 covers instruction 8, not 11
- read in full: no
