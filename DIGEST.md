# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### merge, report seq 21 (needs-you), 15:13
- Coherent golden jobs 12508743-45 failed at check_reference (own GOLD_ACCEPT error); orbit 12508746 ran and judged (a/c not separable, d not testable). --real-7oct ignores ZSQW_TEMPLATE_FILE.
- Three new sbatch prepared (cap 49) at Alistair's terminal.
- for overseer: job failures, orbit (d) and real-slot template questions, new terminal ask
- read in full: yes

### 37, report seq 6 (needs-you), 15:38
- Alistair's yes to guard fold pricing; done on fullrun37 46e625d, suite 913/0/5, queued; golden prediction recorded.
- Asks merge to merge fullrun37 after the current golden and rerun coherent + orbit golden.
- for overseer: no plan step covers it
- read in full: yes

### 27, report seq 13 (needs-you), 14:57
- Alistair: keep sealed, known-pulsar recoveries sealed too (REV. 13, a48b2b5).
- Asks overseer to accept the PROPOSED seal consequences in 1.4.
- for overseer: NEEDS YOU for overseer
- read in full: yes
