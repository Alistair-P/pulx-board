# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 15, report seq 47 (needs-you), 18:58
- duplicate refine_shortfall.py removed on Alistair's yes; d109 fast-forwarded to b807a83 = d109k; window (c), gallery review, params.conf merge and D127 still with Alistair
- for overseer: plan 15.24 (report to overseer)
- read in full: yes

### 23, report seq 4 (needs-you), 19:16
- C1 pre-registration 15.241; 10x-depth rescoring and aggregator coded, suite 927/0/5 (ee50f4f, not queued)
- for overseer: design C budget (Alistair) and two choices in the pre-registration; no plan step
- read in full: yes

### 24, report seq 3 (needs-you), 19:09
- C2 design: octave-wide scaling blind to narrow red features; post-search diagnostic D1/D2; pilot 1, main <= 40 core-h
- for overseer: first report (D120); O22, D1/D2, main-run approval, 15.245
- read in full: yes

### 37, report seq 4 (running), 19:01
- fullrun37 written (uncommitted); pilot cap 216, expected 75-115 billed, for Alistair's terminal; refine folds unpriced (~+2,000 core-h INFERRED)
- for overseer: plan 37.5; new terminal ask (ALERT)
- read in full: yes

### 48, report seq 4 (needs-you), 19:13
- completeness maps: A ~5,000 / B ~15,000 billed (15.246, 32e9b8b); checklist line #54
- for overseer: first report (D120); science choices; numbering conflicts with #50's renumber
- read in full: yes

### 50, report seq 4 (needs-you), 18:53
- coherent long-orbit bank: a50 -12 to -17% only at P 1-2.5 d, low octave; recommends close; renumbered checklist #48->#50, #50->#53 on Alistair's yes
- for overseer: first report (D120)
- read in full: yes

### 51, report seq 3 (needs-you), 18:53
- cross-epoch: small gain, few campaigns; model-only v2 study (<= 10 core-h) or close (15.244)
- for overseer: first report (D120)
- read in full: yes

### 52, report seq 3 (needs-you), 18:50
- MOS for v2 recommended (gain only below 0.2 Hz); NuSTAR not in the blind search; no checklist line added
- for overseer: first report (D120)
- read in full: yes
