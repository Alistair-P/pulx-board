# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 15, report seq 27 (needs-you), 00:32
- M82 "cur" rebuilt as fresh [obsid:d63cur] sections (cause of 12478395's failure: different barycentring positions); tests pass; d63veto merged into d63.
- New terminal ask: `sbatch slurm/submit_d63val_rerun2.sh` in wt_d63veto, cap 8 billed core-h (expected 2-5). Instruction 27's items 1-5 not reported on.
- held: for overseer (15.5/15.6: validation and M82 pairing go to the overseer); terminal ask listed, alert
- read in full: yes

### 44, report seq 19 (needs-you), 01:02
- Stage A done (A2 12479693, ~7.7 core-h; Stage A ~12.3). Shortcut fails its committed test on the orbit arm (+0.103, 95% [0.051, 0.156]); other arms and pooled pass; shortcut under-predicts throughout.
- No Stage B per the rule; options (i)-(iii) for Alistair; detmap46 not queued.
- held: for overseer (44.7)
- read in full: yes
