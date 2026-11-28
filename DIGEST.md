# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 15, report seq 15 (needs-you), 18:47
- Validation harness, set script and params on d63 38c44ab (851/0/3); D67 swap applied; nothing run. Price measured: pilot ≤6, full ~4-20 billed core-h.
- New: two neighbour fields' current baselines fail preflight; asks Alistair -P or drop. M82 questions still open.
- for overseer: no plan step (15.5); new NEEDS YOU for Alistair
- read in full: yes

### merge, report seq 13 (idle), 18:17
- longpext on main (0a712cc), suite 829/0/3, no golden; figidx46 dropped as no-op.
- Asks #13 to fix cert13's manifest field; informs #44/#46. No plan step triggered.
- held: idle (merge.1); relay requests listed for overseer
- read in full: yes
