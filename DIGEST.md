# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 15, report seq 51 (done), 21:50
- (iii) recorded in 15.229 (55)(6 iii) as superseded by R2, docs only (d109study f6b523f); no jobs.
- for overseer: no plan step covers instruction 51's report
- read in full: no

### 48, report seq 4 (needs-you), 21:50
- Alistair approved narrow pulse and priors (15.249 (9), c1fd8d3). Orbit arm above 0.425 Hz priced: 0.425-0.85 Hz ~635-825 billed; 0.85-1.7 Hz full ~10-13.5k, spot check ~1.3-1.7k.
- for overseer: NEEDS YOU on the orbit-arm measurement (Alistair's, over 50 core-h); checklist #54 = board 48
- read in full: yes

### 52, report seq 5 (needs-you), 21:50
- MOS step 0 prepared and pre-registered (15.250, mos0 05cd4f8); Alistair chose trials option (b). Files 187,563 / 200,000.
- for overseer: new terminal ask (sbatch, 4.5 core-h billed); affected-octaves definition to confirm; tell #27 and #37; file-count check
- read in full: yes

### 53, report seq 1 (needs-you), 21:50
- Alistair accepted the rule (a) deviation; refine53 20e5721 queued. Open: f_peak for matching (recommends no for v1.0).
- for overseer: #53's option is settled (merge.7 trigger, half); f_peak question
- read in full: yes

### 37, report seq 5 (running), 07:50
- Sensitivity pilot 12502585 COMPLETED (13.3/4.25/0.22 h at 136/80/31 ks, RSS < 1.3 GB); 136 ks search 12502582 still running (13.3 h, expects 20-30 h). ~53 billed of cap 216. Fold model predicts 11.4-12.8 h of folds.
- for overseer: plan 37.5 sends its reports to the overseer; no NEEDS YOU
- read in full: yes
