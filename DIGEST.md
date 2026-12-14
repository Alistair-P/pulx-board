# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 15, report seq 73 (done), 21:50
- Stage A PASS (template moves <= 0.11 sigma); M51 ULX-7 option (a) PASS (<= 0.010 sigma), hook off, M51 S soft-high (62w).
- Asks the board's word to queue rmk + rmk-m51 for merge; adoption of template_rmk.npz is Alistair's.
- for overseer: plan 15.27 sends its reports to the overseer
- read in full: yes

### 52, report seq 21 (needs-you), 23:00
- J2 12551852 TIMEOUT after 8/20 blocks (16 core-h, whole cap); likely dead pool worker; pool fixed (e3a8c39), tests 4/4.
- New terminal ask: sbatch submit_mos5_N2b.sh (J2b, cap 12, ~3-4). SW line, bin rule, seal-deviation record still Alistair's.
- for overseer: job failed (ALERT); no plan step for #52
- read in full: yes
