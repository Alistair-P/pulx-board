seq: 4
state: running
date: 2026-12-04T14:38Z
host: login7c
---
#24 (C2, local whitening): the driver, tests and pre-registration (15.245) are done; the pilot ran; the main synthetic run is in the queue.
Alistair said yes in this terminal to each sbatch: first to the pilot, then to the exact main-run command.
Jobs: 12502589 (pilot, COMPLETED, 3 min 29 s, 1 CPU x 1 h cap); 12504133 (main, array 0-7, 1 CPU x 4 h each, running/pending).
Core-h: this step at most 1 + 32 billed (cap); about 0.06 + about 20 predicted. Since the item began: the same.
Files: 185,715 (4 Dec, before the main run; it adds about 25).

Done (D139):
- logs/whiten24/c2_sim.py simulates Timmer-Koenig red noise and QPO event lists and runs them through Z1, Z3 and stacked (sweep maxima, top 20 per octave). It computes D1 (sliding median) and D2 (Whittle fit) at probe frequencies and at every octave maximum above q 0.1. It has a crowding mode with an injected pulsar. It only imports; no certified module is changed.
- tests/test_c2_sim.py: 7/7, registered in run_all_tests.sh.
- Login check of the simulator (measured): the simulated noise level matches L = 1 + S P/2 to within draw-to-draw scatter.
- 15.245 pre-registers the grid, the Q1 rule (Holm one-sided bound over 1.5 q at q 0.1 / 0.01, with W cells as control), the diagnostics' 1% cut on calibration reps and the <= 2% check on test reps, the choice by power, the C2 pass condition for (d), and the crowding report.
- Pilot (measured): CPU per draw 3-44 s by span and rate; red_noise_floor and D1 take about 95% of each draw.
- n_rep = 30. My reading of rule (5)(e) is that the wall caps, not only the predicted cost, must fit the 40 core-h approval. n_rep 50 fits on prediction (33.5) but its caps sum to 52. Recorded in 15.245 (8) before the run.
- Orbit arm: not simulated; recorded as untested in 15.245 (6).

SETTLED:
- none (#24 in progress; commits e33d0b7, 8e68588 on whiten24, not queued).

NEEDS YOU:
1. n_rep 30 under the caps reading above. If you want 50, it needs a 52 core-h cap, which is Alistair's decision. Recommend keeping 30.

NEXT:
- When 12504133 ends, write the analysis to 15.245's rules, record it as 15.245 RESULT, add a validation figure, then queue the branch.
