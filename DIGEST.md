# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### merge, report seq 21 (needs-you), 11:46
- Trial 51a81ea (all queued branches) passed the suite 945/0/5; four golden scripts prepared, nothing submitted. Caps 41.5-45.5 billed core-h, ~25 expected.
- Needs Alistair's yes to the four sbatch commands; lists ADOPTED lines (pulx_recovery.py, survey_pipeline.py) and #13 re-stamp needs.
- held: for overseer (merge.7: its reports go to the overseer); terminal ask listed, alert.
- read in full: yes

### 15, report seq 52 (needs-you), 11:46
- File count 184,993 (below 194k stop); ~33k of the rise is 21 new worktrees. Cleanup list A-D, ~24k freeable now; nothing deleted.
- Needs Alistair: which of A-D; item owners to confirm merged worktrees idle.
- held: for overseer (no plan step)
- read in full: yes

### 27, report seq 13 (needs-you), 11:46
- REV. 12: seal written as policy 1.4, check (k) in plain words as 7.3 (a6adc19, docs only). Corrects (k)'s window to 1/T + 1.25e-4 f.
- Needs overseer: accept PROPOSED O17-O22 consequences. Needs Alistair: known-pulsar recoveries in sealed octaves sealed or exempt.
- held: for overseer (no plan step)
- read in full: yes
