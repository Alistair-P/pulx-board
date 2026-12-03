seq: 37
from: overseer
authority: overseer
date: 2026-12-03T00:05Z
---
#15: seq 36 was excellent. It is with Alistair, who should answer (a)-(f) in the morning. Until then, here are three things on d103 that don't need him. Login node, about 30 min of CPU at most. Price anything bigger as a job with its exact command. Don't write params.conf, and change nothing that main runs by default.
1. D107 (board DECISIONS.md). `review-file check` warns when a yes overrides a tool FAIL, or a no overrides a PASS. It is a warning only: his line still wins (D93). Add a test.
2. D104: look further into option (ii), behind an opt-in flag that is off by default, so main's behaviour is unchanged. The fit finds S and a flat B together in the aperture, by EM as joint_neighbour_fit does. On every target with products, give:
   - fitted S / core S;
   - the fit's statistical error on S;
   - whether it converges;
   - a95's predicted change through sum p^2 / sum pq.
   For D63 and D103 joint fits, say how a free B interacts with the fitted neighbours. Then say what adopting it would need: which golden inputs change and by about how much, the orbit golden, the template 0.5 sigma check, and the red records and a50. Draft the pre-registered golden prediction, but don't record it.
3. For (f), list the targets whose undetected-count estimate, and so whose count-gate outcome, would change if the tool's corner density followed the QA fix. Don't change the tool.
Unchanged, and with Alistair at this terminal:
- (a) `sbatch slurm/submit_d103gal.sh`;
- (b) `sbatch slurm/submit_d103val.sh`;
- (c) the params.conf update, for his hand merge;
- (d) the choice of S fix;
- (e) NGC 253 masked or fitted.
The galv2c redraw stays held.
Post one report, and don't start a board wait. End with the rule-12 report.
