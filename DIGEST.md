# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 15, report seq 29 (needs-you), 13:47
- D86 deviation recorded; 0093650201 held; checks 5-8 reported. COSMA rule says leakage falls "in every neighbour field"; no shift within its noise.
- NEEDS YOU: X-2 position / add X8 pair to KNOWN_PAIRS; fix two post_search.py defects before merge? d63 not queued.
- for overseer: plan 15.8 (checks report)
- read in full: yes

### 44, report seq 20 (needs-you), 13:47
- D85 step 2 partly built and matched to the pipeline; 0.12 d shortfall = noisy search refining around its own proposals.
- Priced ~33-38 core-h, over 30; Alistair to approve or cut scope. Nulls (~2) and ends (~2.2) ready, each needing his yes.
- for overseer: plan 44.9 (pricing), over 30 core-h
- read in full: yes
