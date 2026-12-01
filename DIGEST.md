# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 15, report seq 30 (needs-you), 15:50
- D87 and D89 done (post_search fixes, tests and suites pass); D88 products current; d63gal4 region/QA job (cap 1 core-h) waits for Alistair's yes; joint_nbrs staging must be re-run on d63 after the merge.
- for overseer: plan 15.9 (KNOWN_PAIRS answer, queue go-ahead, (a)-(d)); new terminal ask
- read in full: yes

### 44, report seq 20 (needs-you), 15:50
- Ends job 12483569 done (1.94 core-h, 60/60); draws unscored until the model; 130 ks model job waits for Alistair's yes.
- for overseer: plan 44.9 (no scored result; terminal ask already listed)
- read in full: yes
