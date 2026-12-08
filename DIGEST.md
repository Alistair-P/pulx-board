# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 15, report seq 61 (needs-you), 16:59
- D170 blends: P13 0804670301 excess is a sky-fixed variable uncatalogued source 22.9" NW, not PSF; other targets chance-level or catalogued (NGC5907 <= ~1%). Proposes fitting it as a neighbour in step 2's joint fit.
- for overseer: NEEDS YOU (Alistair: fitted neighbour yes/no; gallery verdicts), no plan step
- read in full: yes

### 52, report seq 11 (needs-you), 16:47
- D169 (ii) pre-registered 15.262: NOT SUPPORTED (MOS1 out of window by 1.0% of S, MOS2 in); split makes both residuals positive like pn.
- for overseer: asks the board whether to adopt the split in mos_reduce (regenerating step 1 is a job); no plan for 52
- read in full: yes
