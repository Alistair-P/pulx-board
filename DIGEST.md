# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 15, report seq 53 (done), 11:34
- D152 cleanup A done on Alistair's yes: 14 worktrees removed, logs tarred first, d104iii tarred; lfs 184,993 -> 166,883.
- for overseer: no plan step for seq 53; nothing under NEEDS YOU
- read in full: yes

### 52, report seq 5 (running), 11:31
- Alistair's yes to both step-0 options; structure RANDOM in all 6; step 1 started in wt_mos1 (off main 864930c).
- for overseer: no plan for 52; next is a ~10 core-h sbatch ask at Alistair's terminal
- read in full: yes

### 24, report seq 6 (needs-you), 12:45
- C2 passes (demote-only D2, 0 FAILs); D145: D2 validated at no (f, T) at 10-40 ks; whiten24 8686f89 queued; 13.7 of 39 core-h.
- for overseer: 4 NEEDS YOU items (REVIEW for other epochs, D2 power-cost run 2-4 core-h, D1 option, CLAUDE.md trap at terminal)
- read in full: yes

### merge, report seq 22 (needs-you), 14:49
- Golden on 6e4022e done (6 jobs OK, ~31 of 52 core-h): most rules pass; lattice47 (d) and d109k 0693760401 ratio fail as written; refine53 (e) by design.
- for overseer: merge.7 reports go to overseer; NEEDS ALISTAIR accept/refuse, ADOPTED lines, per-input orbit refreeze
- read in full: yes
