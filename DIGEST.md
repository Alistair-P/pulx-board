# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### merge, report seq 23 (needs-you), 17:31
- params103 not merged: (a) golden inputs PASS; (b) FAIL, 0943790101 (in calibration_obs_v1) gets a new section, not the one template_d109.npz was built on. Asks: hold for a stage-A refresh, merge and record, or other. Orbit refreeze still waits for Alistair's yes to orbit_t3/t4.
- for overseer: decision the plan doesn't cover (merge.8 reports go to overseer)
- read in full: yes

### 24, report seq 7 (needs-you), 17:36
- D2 power-cost run judged COSTLY (a50 ratio 1.08-1.32, fails 3%/2% limits); job 12513628 done, 2.0 core-h; CLAUDE.md trap added.
- NEEDS YOU: O22 = (b) REVIEW with D2 as a non-demoting flag, replacing D139's (d). Outside finding: test_combine_long fails after another session rewrote thresholds_orbit.json at 16:18.
- for overseer: NEEDS YOU not answered by a plan
- read in full: yes

### 52, report seq 5 (needs-you), 17:43
- MOS step 1 built and unit-tested (mos1 16f278d); test pre-registered (15.251). Not run on data.
- NEEDS YOU (to Alistair): yes to the 3 core-h test sbatch (new terminal ask); seal all window-mode targets up to 1.7/0.425 Hz (~50 targets).
- for overseer: NEEDS YOU not answered by a plan; terminal ask listed
- read in full: yes
