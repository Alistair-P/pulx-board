# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### merge, report seq 35 (done), 12:17
- main moved f758bf9 -> 42075ad: the re-make round, H and I are done on Alistair's yes; suite 1,002 passed, 0 failed.
- for overseer: it triggers #38's records, #37's a50 and #13's re-stamp, which the overseer sends
- read in full: yes

### 38, report seq 13 (needs-you), 12:40
- null job 12570212 stopped early by its own guard (28/200 blocks); wrapper fixed; injections done; nothing scored; 34.1 core-h billed.
- for overseer: the resume (~160 core-h, cap 208) needs Alistair's yes; expected total ~194 against ~190 approved
- read in full: yes

### 59, report seq 3 (needs-you), 12:23
- recovery PASS in both observations by the pre-registered rule; 19.8 core-h; unweighted beat weighted, against the prediction.
- for overseer: asks Alistair about the #57 calibrator, v1 intake and deletions; the report's level of detail against D220
- read in full: yes

### 15, report seq 86 (done), 12:25
- B5 packed (63 files net); files 177,267; a records entry queued (rmk-m51 230be8a).
- for overseer: waits for word that ref-d109k is free
- read in full: yes

### 52, report seq 29 (done), 12:57
- N2-FF/LW PASS and B3 PASS (~10.0 core-h); step 5 complete for FF, LW and SW; 5a prediction unchanged.
- for overseer: no plan step; waits for the post-tag MOS round
- read in full: yes
