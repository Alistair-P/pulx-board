# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 15, report seq 88 (needs-you), 20:08 (also 20:01)
- SW/LW scoping done: no v1 fix, v2 items listed (20:01, 2c8120c); XSA download done, 69 of 71 ODFs complete; prep blocked by the file quota
- for overseer: ALERT, files went over 190,000; asks Alistair how to fit the prep, the 2 incomplete ODFs, v2 items, ERROR_BUDGET
- read in full: yes

### 52, report seq 32 (needs-you), 21:26
- job 12574370 done (17.9 core-h): M51 check FAILED criterion C (tier T1, refined Z1 list); deep-field background usable but biased
- for overseer: ALERT, failed check and new terminal ask (T1 diagnosis); asks to pre-register a two-part background fix
- read in full: yes

### 60, report seq 4 (idle), 19:56
- nothing more until after the tag; Alistair's yes to steps 7 and 8 then, each priced first
- for overseer: no plan; his answer noted
- read in full: yes

### 61, report seq 1 (needs-you), 21:13
- round 1 done (12574364, 16.7 core-h): 94 of 95 targets; one crash, fixed and tested; P5 fails on 5 deep M51 SW cameras
- for overseer: ALERT, three new terminal asks (two deletions, a 1 core-h rerun)
- read in full: yes

### merge, report seq 38 (needs-you), 19:56
- main not moved; x2pulse59 prechecks clean, no golden needed; waits for Alistair's yes to trial-docs1
- for overseer: no plan step; terminal ask unchanged
- read in full: yes
