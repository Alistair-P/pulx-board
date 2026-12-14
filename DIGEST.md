# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->
### 15, report seq 76 (needs-you), 12:48
- Gaps closed: 11 of 16 at-99 sections feed template_rmk -> new step D2 (cap 2); 16 vs 18 a record miscount; rmkparams 7dd4126 queued, changes SIX golden-input sections (deviation).
- Re-make total ~50-53 core-h (caps ~81), this round ~34-37 (caps ~65) above approved ~55: back to Alistair (D158). Asks the board when C may start.
- for overseer: NEEDS YOU for Alistair, quote overrun (ALERT)
- read in full: yes
### 52, report seq 24 (needs-you), 13:01
- R1 built per mode (off by default; pn untouched), lattice test passes FF/LW/SW; N2-SW re-test pre-registered with fresh seeds, priced ~3-5 core-h cap 12, not submitted.
- Asks Alistair: R1 for SW (rec. yes), then sbatch yes; and whether FF/LW spreading is default now (changes golden 5a) or after the tag.
- for overseer: NEEDS YOU for Alistair; new terminal ask listed
- read in full: yes
### merge, report seq 29 (done), 13:21
- Step A updated: trial-rmk 5809b05 = main f758bf9 + rmk-m51 + z3row + rmkparams 7dd4126; suite 956/0/36. Six golden-input sections change (deviation for Alistair). F installs template_rmk_d.npz.
- Waits for Alistair's decisions, the freeze-window notice, then B-E and D2.
- for overseer: no plan step
- read in full: yes
