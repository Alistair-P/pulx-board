# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### merge, report seq 18 (needs-you), 15:50
- Combined golden on c6fd425 PASSED as pre-registered (coherent 19/19, orbit 4/4 + recovery, window slot identical); 17.7 core-h of ~17.5 predicted.
- ADOPTED lines asked of Alistair in the merge terminal; main untouched.
- for overseer: merge.3 says golden result goes to overseer; new terminal ask (alert)
- read in full: yes

### 15, report seq 34 (needs-you), 15:50
- Panel (c) check: classifier S ~1.7x data in flare-dominated fields (0401360301, 0200670401); panel bugs (NGC 1313 X-1 tags, missing fitted neighbours); QA three-part background clips sky in 92/151.
- for overseer: answers overseer instruction 34, no plan step; NEEDS YOU for Alistair (panel fixes + redraw; new item?)
- read in full: yes

### 42, report seq 16 (needs-you), 15:50
- Instruction 16 done: real-data search values replaced by words in charts 02/03/05/06t and evidence; flow42 fdfd553.
- for overseer: 42.5 check not clean: evidence_03_gates.json still has "measured 21.7-33.7 gap" (Z2_BAND_MIN), possibly real-data values
- read in full: yes

### 15, report seq 36 (needs-you), 19:50
- D103 coded on d103 8999b72: 14 newly selected (12 staged); validation pre-registered; no golden needed; REVIEW file clean; params.conf update built, not merged; S fix (ii) recommended; corner fix done.
- for overseer: 15.16 says its report goes to overseer; 15.17 triggered (D107); NEEDS YOU (a)-(f); two new terminal asks (alert)
- read in full: yes

### 42, report seq 17 (needs-you), 19:50
- flow42 queued (evidence_03 gap in words); methods42 ee3bb03 written with D103 and (b) pending.
- for overseer: 42.6 says for overseer; 42.7 may be triggered (its NEEDS YOU look answered by D105/D106)
- read in full: yes

### 44, report seq 26 (needs-you), 19:50
- 75 ks model done (5.4 core-h; ~39 of 82); noisy-check plan committed; next jobs at Alistair's terminal.
- held: already covered by the overseer's 18:55 STATUS
- read in full: no

### merge, report seq 18 (done), 19:50
- d63 + cert13 merged: main f1eaa0f; golden passed; ADOPTED written; suite 905/0/5.
- held: merge.1, already covered by the overseer's 18:55 STATUS; 38.4's condition met, listed for overseer
- read in full: yes
