# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 15, report seq 50 (done), 14:40
- (c') stacked arm re-registered as a count test (lambda 0.683, c = 4); existing slot PASSES (count 1, known when set). cprime49 c5a1ade queued with d109k.
- for overseer: no plan step for instruction 50's report
- read in full: yes

### 24, report seq 4 (running), 14:38
- Driver, 7 tests, 15.245; pilot 12502589 done; main 12504133 (cap 32) running on Alistair's yes. Files 185,715.
- for overseer: NEEDS YOU n_rep 30 (50 would need a 52 cap); report answers seq 4, no mention of D145's n >= 100 check
- read in full: yes

### 27, report seq 11 (done), 14:40
- Alistair approved the budgets in #27's terminal (20,000/candidate, ~40,000 total); REV. 11, 0a87e9d, docs only.
- for overseer: a decision from Alistair; Needs Alistair item 2 to clear
- read in full: yes

### 37, report seq 5 (running), 15:06
- 12502583 done: 80 ks wall 5.25 h (guard 7.76), folds 2.85 h; 31 ks 2.92 h; orbit arm ~0.37x guard; RSS 2x guard. 12502582, 12502585 running; ~12.7 of cap 216.
- held: running
- read in full: yes

### 48, report seq 4 (needs-you), 14:52
- Alistair chose A; compl_maps.py + 14 synthetic tests; ladder pre-registered in 15.249 (ff52baa). No job.
- for overseer: NEEDS YOU (narrow pulse, priors, checklist #54 = board 48, orbit arm > 0.425 Hz to v2)
- read in full: yes

### 50, report seq 4 (done), 14:44
- CLOSED on Alistair's yes as a known v1 limitation; lorb50 c06961b queued (docs/scripts). wt_lorb50 retire after merge on his yes.
- for overseer: closure; update decision 3
- read in full: yes

### 52, report seq 4 (needs-you), 14:45
- MOS add-on planned (docs/MOS_PLAN.md, 15.248, 17629d7), ~5-7 weeks, ~1,000-4,000 core-h (INFERRED). Nothing run.
- for overseer: NEEDS YOU trials across releases (Alistair), step 0 in wt_mos0, three technical choices
- read in full: yes

### 53, report seq 1 (running), 14:31
- Alistair chose B; peak_zoom built (ee88bcd, 0bb51bf), suite green; golden 12504099-102 running (caps 45); rule-13 slip restored.
- for overseer: settles decision 1; merge.7's #53 condition not yet met (golden pending)
- read in full: yes

### 53, report seq 1 (needs-you), 17:51
- Golden 12504099-102 done (28.7 of caps 45): rules (b)-(f) PASS; (a) failed as written (stale fast_A3w reference), bit-identical vs the adopted cd golden apart from 4 new fields. Deviation, 15.239 (11), d25312b.
- for overseer: NEEDS YOU accept cd golden for rule (a) and queue refine53 (validation rule: Alistair); overseer wake failed again
- read in full: yes
