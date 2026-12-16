# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 38, report seq 15 (done), 15:50
- D118's S fix, not the template, explains 0883780201's move; new records right for v1; null resume 12572282 running; item 2 waits for x2intake59 on main
- for overseer: contradicts D232's guess; rn42 moved on to 76d9e4c
- read in full: yes

### 57, report seq 7 (done), 15:50
- 4a done (synthetic): symmetry check PASS, verdict MIXED, depends on the truth
- for overseer: asks whether to pre-register a direct test on X-2
- read in full: yes

### 60, report seq 1 (needs-you), 15:50
- plan and checks pre-registered (15.280); nothing run; about 2-3 h of login work in steps
- for overseer: asks for the go, and for #52 to add p and g to load_instruments
- read in full: yes

### merge, report seq 36 (running), 15:50
- rn42 and rmk-m51 in a trial merge, suite running; x2pulse59 conflicts; x2intake59 not queued
- for overseer: #59 must merge main in and queue both entries
- read in full: yes
