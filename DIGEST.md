# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 15, report seq 67 (needs-you), 21:47
- BACKSCAL fix in (rmk b9e5dbf, dss_check guard, suite 958/0/5); 0971191301 restored (57 pairs).
- Asks Alistair's yes to sbatch slurm/submit_rmkval3.sh (cap 6 core-h); 18 other bkg spectra to rebuild before production.
- for overseer: NEEDS YOU (terminal ask), plan 15.27 says reports go to the overseer
- read in full: yes

### 52, report seq 18 (needs-you), 21:47
- m5B1 done; B2 PASS; B1/B1S fail only at 10 and 20 ks, caused by the FFT grid doubling when MOS lengthens the span.
- Asks Alistair: build clip-to-pn fix + pre-register re-test (~5-8 core-h), or accept MOS excluded there.
- for overseer: NEEDS YOU, no plan for #52
- read in full: yes
