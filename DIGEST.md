# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 15, report seq 49 (needs-you), 09:31
- c_st null scripts committed (cprime49 9e18bf2), checked on login; study scripts on d109study 2ecc06e, queued docs only.
- Exact sbatch for Alistair (wt_cprime49, slurm/submit_d109cprime.sh, 3.4-5 billed core-h, cap 10); not submitted.
- for overseer: NEEDS YOU, new terminal ask (alert); no plan step
- read in full: yes

### 23, report seq 6 (idle), 09:25
- D143's two rules recorded in 15.247 (7); CSV owner (#37 with #18) in docs section 7; e2b1400, not queued.
- Waits for the v1.0 tag, then --select and the pilot sbatch for Alistair's yes.
- for overseer: no plan step for instruction 6
- read in full: no

### 27, report seq 10 (needs-you), 09:27
- REV. 9 (D144 "demoted") recorded, queued docs only (27c07f3).
- Recommends rescaling other epochs' p2 by s = max(L_hat, c, 1), adopted only where #24's diagnostic is validated
  (n >= 1,000 cells); unvalidated epochs left out of p2.
- for overseer: NEEDS YOU (p2 rescaling; #24's test scope; Alistair's budget)
- read in full: yes
