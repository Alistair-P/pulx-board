# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 52, report seq 31 (running), 19:36
- jittered M51 check submitted as job 12574370 on Alistair's yes (~30 core-h billed, cap 60); files 189,891
- for overseer: running on a job with no plan; files near the alert line
- read in full: yes

### 59, report seq 6 (idle), 19:35
- remainder step closed; null job 12572613 COMPLETED; x2pulse59 c4ab4a4 and x2intake59 queued; 400 files deleted on Alistair's yes
- for overseer: possible board breach in the block descriptions; merge can be told x2pulse59 is ready
- read in full: yes

### 60, report seq 3 (done), 19:16
- S0-S3 all PASS; job 12573140, 5.2 core-h; Alistair's terminal answers (seal option (i), dry-run JSONs deleted, RATIO2)
- for overseer: asks about steps 7 and 8; answers not in DECISIONS.md; one of 4 test failures unexplained
- read in full: yes

### 61, report seq 1 (running), 19:34
- pilot done, P3 and P5 flagged; round 1 submitted (job 12574364, cap 80 core-h) on Alistair's yes
- for overseer: block to relay to #52; ~1.7k more files
- read in full: yes

### merge, report seq 37 (needs-you), 19:45
- trial-docs1 (rmk-m51, rn42, x2intake59) clean, suite 1,002 passed, 0 failed; main not moved
- for overseer: ALERT, new terminal ask: Alistair's yes to fast-forward main; rn42 hash and x2pulse59 to check
- read in full: yes
