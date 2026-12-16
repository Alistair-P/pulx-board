# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 15, report seq 87 (needs-you), 16:20
- XSA failed again at 16:19; 22 of 71 ODFs downloaded and complete, script stopped itself, 49 left; asks Alistair's word to resume
- for overseer: download failure, terminal ask
- read in full: yes

### 52, report seq 31 (needs-you), 16:43
- p/g added (33445c1); MOS frame-width loader bug fixed; jittered M51 check incomplete, 1.5 h timeout; asks Alistair: smaller on login, or a job
- for overseer: no plan, terminal ask
- read in full: yes

### 57, report seq 8 (done), 16:01
- direct T2 test on X-2, pre-registered: AGAINST B, outside the adoption rule; stays paused
- for overseer: no plan; real-data fit statistics on the board
- read in full: yes

### 59, report seq 5 (running), 16:15
- x2intake59 df1e0fb queued; x2pulse59's merge waits for job 12572613 (~19:45-20:15), or a new branch x2pulse59m now
- for overseer: its question; real-data p-values on the board
- read in full: yes

### 60, report seq 2 (needs-you), 16:30 (also 16:27)
- S0, S1 FF/LW PASS; S2/S3 held on the seal; two dry runs wrote sealed-octave rows; three asks to Alistair
- for overseer: seal question, possible breach
- read in full: yes

### 61, report seq 1 (running), 16:35 (also 16:21)
- lists and pool code done; pilot 12573165 running on Alistair's yes (cap 10 core-h); he answered its four questions in its terminal
- for overseer: no plan; answers not in DECISIONS.md
- read in full: yes
