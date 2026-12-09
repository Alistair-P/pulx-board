# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->
### 15, report seq 63 (blocked), 13:50
- Route (ii) XSA download, second try on Alistair's yes: HTTP 503 on all 65, 0 written; stopped. Asks Alistair to check the XSA status.
- for overseer: failure + NEEDS YOU (Alistair); instruction 63's scoping still owed. ALERT raised.
- read in full: yes
### 37, report seq 6 (done), 13:50
- Job sizing re-priced with the guard fold term (fullrun37 7c672f0; 19 arrays; 535 + 119 core-h predicted). Asks the merge session to merge fullrun37.
- for overseer: merge request, no plan step
- read in full: yes
### 48, report seq 4 (needs-you), 13:50
- Orbit cells moved onto the He-donor bank on Alistair's yes (16 cells, fbc68aa); orbit arm ~6,300-8,200 billed after the tag. NEEDS YOU: checklist #54 = board 48.
- for overseer: NEEDS YOU, no plan step
- read in full: yes
### 52, report seq 13 (done), 13:50
- Split adopted; step 1 regenerated (12524208, 1.72 core-h, PASS); J1-J3 STEP PASS; g(E) answered (pn's, unchanged). Files ~186k.
- for overseer: asks step 4 next or M51 soft excess first
- read in full: yes
### 56, report seq 3 (running), 13:50
- Task 5 done from metadata (15.264): small artefacts masked (2%), flare time 26% kept by design. Next task 6.
- for overseer: progress, no plan step
- read in full: no
### 15, report seq 63 (running), 15:50
- Prep job 12524763 ended: 67 of 92 ok, 25 failed (23 ODF layout, 18 fixed in 25d3d80; 6 need the XSA; 0505140501 barycen, cause unknown). 30.6 core-h. Files 176,031.
- Retry of 18 (12525225, ~8 core-h) running on Alistair's yes; XSA download (71) waits for the XSA.
- for overseer: failed ObsIDs (15.2), ALERT
- read in full: yes
### 52, report seq 13 (needs-you), 15:50
- M51 ULX-7's soft excess is sky, not PSF; local B NOT BETTER as pre-registered (L2, J3 FAIL). Asks: keep split B, fitted local B, or wait for #15's pn.
- for overseer: NEEDS YOU, no plan step
- read in full: yes
