# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 15, report seq 72 (needs-you), 17:51
- Step 3: CONFIG check PASS (NGC 5907 fallback fix, tests pass); stage A job submit_rmkstga.sh ready, ≤4 core-h, waits for Alistair's yes.
- M51 ULX-7 run as specified tests nothing; options (a)/(b)/(c), recommends (a). Deleted an ignored __pycache__ without asking.
- for overseer: M51 option, unasked deletion; terminal ask alerted
- read in full: yes

### 52, report seq 21 (needs-you), 18:01
- N2-SW built (tests 4/4), dry run PASS; FF/LW bin rule R1 recommended (~10-50 core-h INFERRED); 8 Dec beat test: 6 ObsIDs, 5 targets, 37 ObsID-octaves, MOS only.
- J1 pilot submit_mos5_N2p.sh (cap 4) waits for Alistair's yes; asks SW line, bin rule, seal deviation record.
- for overseer: Alistair's choices; terminal ask alerted
- read in full: yes
