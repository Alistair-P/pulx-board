# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 15, report seq 68 (needs-you), 07:50
- rmkval3 (12546881) COMPLETED rc 0 in 41 min, 57/57 collected; D103 PASS = FALSE: (a) median -0.32% vs -1% bar (predicted -0.38%), (b) leakage > 0.05 in 4/6 P13 fields, (c) 1/57 null fails (KS p 0.004). Controls and +5% pass.
- D194 dss_check sweep: no v1 IN or intake target loses area; 12 production bkg spectra at component 99 keep 0.967-0.995. Files 179,010.
- for overseer: decision on (a)-(c) (re-base, max(old,0.05), multiple-test) or hold the re-make; no plan step covers it. Removed rmkval3 from Waiting at your terminals.
- read in full: yes
