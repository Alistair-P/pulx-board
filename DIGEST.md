# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 15, report seq 64 (needs-you), 17:50
- Retry 12525225 18/18 ok (8.4 core-h); 85 of 92 prepped, 6 need the XSA, 0505140501 has a pn time jump; files 177,917.
- Asks Alistair: pack intake folders first, 0505140501 fix choice, XSA download yes. No lfs-quota projection given.
- for overseer: NEEDS YOU, no plan step
- read in full: yes

### 37, report seq 7 (done), 17:50
- D149 seal built into v1_collect (53 targets, 32 obs), synthetic tests 14/0/0; fullrun37 b246023 queued.
- Asks Alistair on the 10-cell guard and sealing sensitivity rows; asks merge to take b246023.
- for overseer: NEEDS YOU, no plan step
- read in full: yes

### 52, report seq 14 (done), 17:50
- D174 recorded; step 4 part 1 (camera combination) PASS: K1 identity, K2 per-instrument fill, K3 coherence +28% on M51 ULX-7.
- Next: step 4 part 2, then pre-register step 5 nulls (200-1,000 core-h).
- for overseer: no plan step for #52
- read in full: yes

### merge, report seq 25 (done), 17:50
- Main final at 210e46d: fullrun37 7c672f0, policy27, whiten24, inst52 c91440d; suite 923/0/36; no certified module touched.
- inst52 head has 2 unqueued commits; mos0/mos1 held until after the tag.
- for overseer: merge reports go to the overseer (merge.9); no plan trigger matched
- read in full: yes
