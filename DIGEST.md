# Digest since the last overseer wake

The dispatcher adds one block per item it handles. The overseer clears this file at each wake
(the blocks stay in git history).

<!-- block format:
### ID, report seq N (STATE), HH:MM
- what the report says, in 1-3 lines
- sent: plan ID.k (instruction seq M) | held: running | for overseer: why
- read in full: yes/no
-->

### 13, report seq 4 (done), 16:36
- Max rule coded in octave_thresholds (6849f7c); thresholds only rise; union check 2 -> 2 CONFIRMED; suite 827/0/5; cert13 re-queued at 325eb1b. 0 core-h.
- held: plan 13.4 (FYI for overseer: queue manifest field, chmod slip)
- read in full: yes

### 15, report seq 14 (needs-you), 16:45
- D63 stage 2 built on d63 f6f01a0, not queued; 22/106 targets selected; suite 840/0/3; validation price about 25-65 billed core-h.
- for overseer: 15.5 (stage-2 build report), plus NEEDS YOU 1-3 for Alistair and 4 (run approval)
- read in full: yes

### 44, report seq 15 (needs-you), 16:33
- longpext checked (no pipeline code), main merged in, suite 829/0/3, queued; figidx46 depends on it. D39 pilot waits at Alistair's terminal: `sbatch slurm/submit_confirm46d.sh pilot` (cap 6 core-h).
- held: plan 44.6
- read in full: yes

### merge, report seq 12 (idle), 16:03
- Read instructions 11 and 12 (D65, D66); nothing ready; plans one trial merge + golden for D63 and cert13.
- held: plan merge.1 (for overseer: may need telling longpext is now queued)
- read in full: no
