# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 44, report seq 35 (needs-you), 15:47
- Part B priced, nothing submitted: one sbatch slurm/submit_phys165c.sh (~32 core-h, cap 40; study 43.5 of 50, cap 51.5). Bank a sin i limit is physical (a_max_ls); gap only M_c > 10 Msun at 0.12-0.63 d, > 4.7 Msun at 0.05 d; no bank above 0.7 d.
- Full alpha map dropped (~15 core-h); upper octave trimmed (full coverage ~670 core-h).
- for overseer: plan 44.19; terminal ask (cap 51.5 > D181's 50)
- read in full: yes

### merge, report seq 27 (needs-you), 15:47
- Round 27 done: main final f758bf9 (fullrun37 86e293c, q41intake a507bd5), suite 931/0/36, manifest clean, no golden; files 173,902.
- Root tree's quota_pack.py byte-identical to main's; asks Alistair's yes for `git restore quota_pack.py; git switch --detach main`.
- for overseer: no plan step for round 27; terminal ask
- read in full: yes
