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
