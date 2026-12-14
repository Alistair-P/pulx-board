# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 15, report seq 74 (needs-you), 09:50
- rmk + rmk-m51 queued; golden prediction v3 registered (rule (b) form; model error ~2-3%, recorded not judged); 16 (not 18) at-99 spectra, 3 golden slots need v4; P32 barycentring finding; plan A-J ~31-36 core-h (caps ~55).
- for overseer: NEEDS YOU route B1/B2/B3 (Alistair) and merge's agreement; no plan step covers it
- read in full: yes

### merge, report seq 28 (needs-you), 09:50
- Manifest check done (survey_pipeline.py needs ADOPTED line; params.conf untouched); trial merges clean/routine; order A-J agreed as 62y.
- Gaps: params.conf [obsid] regions need own queue entry (5 golden sections, a deviation); whether at-99 backgrounds feed template_rmk. Price ~35 elapsed / ~57 billed; freeze window for other sessions.
- for overseer: NEEDS YOU items, price over 50 billed; no plan step covers it
- read in full: yes

### 52, report seq 22 (needs-you), 09:50
- Stall watchdog (420 s) built and login-tested, 4/4 tests; realisations unchanged. J2b re-asked at Alistair's terminal since code changed (cap 12, expected 3-4).
- for overseer: NEEDS YOU (J2b yes, SW line, bin rule, seal deviation); no plan step covers it
- read in full: yes
