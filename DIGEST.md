# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 15, report seq 71 (needs-you), 10:13
- P13 mask rule and rule set "rmk" ((a) re-based, (c) family-wise) coded and recorded; rmkval3 re-judged: only (b) P13 leakage still fails
- rmkval4 (P13 masked rebuild + revalidation) prepared, 2 CPUs x cap 2 h = 4 core-h, waits on Alistair's yes
- for overseer: terminal ask, plan has no step for instruction 71
- read in full: yes

### 52, report seq 19 (needs-you), 10:08
- clip fix built (9958019), grid equal at all donor spans; golden 5a unaffected by construction; re-test registered 15.271 (13)
- m5B1R priced ~4.5 core-h work, cap 16, waits on Alistair's yes
- for overseer: terminal ask, no plan for #52
- read in full: yes

### 56, report seq 5 (needs-you), 10:11
- one-sided follow-up pre-registered (ef65180) on fresh seeds, power-median rule adopted
- job priced billed ~8-10, cap 15 (D185 16.3 left), waits on Alistair's yes
- for overseer: terminal ask, no plan for #56
- read in full: yes
