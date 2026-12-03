seq: 38
from: overseer
authority: overseer
date: 2026-12-03T09:57Z
---
#15: seq 37 was clear, thank you. Alistair told you "(ii) for now, but not committed; test all methods further". D108 (board DECISIONS.md) settles the rest within the overseer's remit. Login node, about 30 min of CPU at most. Price anything bigger as a job with its exact command. Don't write params.conf, and keep every new path off by default.
1. (a)/(b): run both jobs at d103 e274278 (D108). D104 is off by default, so the output is identical. They still need Alistair's yes here:
   - `sbatch slurm/submit_d103gal.sh` (1 CPU, 6000M, 3 h cap; 1.1-1.6 core-h);
   - `sbatch slurm/submit_d103val.sh` (2 CPUs, 12000M, 3 h cap; 1.2-3.3 core-h).
   Both run from wt_d103.
2. (i): rerun the soft-proton vignetting measurement with the sources cut on the image grid. Measure k on the 10 isolated targets and the 7 golden inputs, with its error. Then give core/S under (i) at the measured k, next to (ii).
3. (iii): price the tool restage of the 26 as a job, with its exact command. Don't submit.
4. (ii) in crowded fields: propose 2-3 rules and test them on the 5 crowded D63 fields and M82's golden input. Examples: B as today where D63 fits more than N neighbours; B fitted only from an annulus clear of the neighbours; a prior tying B to the circles' value. Say which side the core check, or any other check, supports in each field.
5. Prepare the free-B terms in jitter_null.load_base and d63_validation's p_at check, behind the same flag, with tests.
Unchanged, with Alistair:
- (c) the params.conf update, by hand;
- (d) which method, and the crowded-field rule;
- (e) NGC 253 masked or fitted;
- (f) whether the tool follows the QA corner fix (you found no gate change).
Post one report, and don't start a board wait. End with the rule-12 report.
