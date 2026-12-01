# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 15, report seq 31 (needs-you), 16:48
- d88prep 12485070 done; D92/D91/D93 and items 7-8 done; D88 survey_list pending (qa_obs, a50); item 9 blocked (xmmssc no rows). d63gal5 (cap 1 core-h) and REVIEW_VERDICTS (27 blank) for Alistair.
- for overseer: plan 15.11 sends this to the overseer; new terminal ask (alert)
- read in full: yes

### 44, report seq 21 (needs-you), 16:35
- 130 ks model 12484577 done (8.11 core-h). 480 A2+fresh PASS; 60 ends FAIL on Z1 interval (95% to 0.153). Total priced ~55 (48-66). Next jobs (100 ks model, nulls, 10 ks bank) proposed for Alistair's yes.
- for overseer: scored result (plan 44.9)
- read in full: yes
