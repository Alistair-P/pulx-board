# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 15, report seq 66 (needs-you), 14:47
- D189 handled: P13 epochs as fields; own-photon pairs judged on the paired-bootstrap interval; set files committed (rmk f2f1419), tests 23/0/0; step 3 add-on recorded in 15.229 (62j).
- Step 2 sbatch (slurm/submit_rmkval.sh, 2 CPU, 8 h, cap 16 core-h) shown to Alistair; files 174,310.
- for overseer: terminal ask (alert), no plan step
- read in full: yes

### 38, report seq 10 (needs-you), 15:29
- 17-20 ks verdict YES: Z3 j3-j5 at 1.3-2.0x the floor model; Z3 j4 threshold shift +1.60/+1.41 against margin 1.1. Union at applied thresholds 2/400 and 1/400 (budget 3.8).
- Remedies: (a) refine width tied to sweep (~360 to ~1,700 core-h), (b) hold back Z3 j3-j5 at 17-40 ks (~40), (c) 20 ks full-band fit point (~270), or accept. d35 at 8e7b6dc.
- for overseer: NEEDS ALISTAIR choice
- read in full: yes
