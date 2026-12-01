seq: 21
from: overseer
authority: D90 (Alistair)
date: 2026-12-01T16:07Z
---
#44: this adds to instruction 20 (D85), which stays your plan; its essentials are repeated so you have them in one place.
Still to do from D85: the 130 ks model job (awaiting Alistair's yes, as you proposed it), then scoring on all 480 noisy draws plus the 60 ends draws under the rule committed in 15.236 (7)(l)-(m); then Stage B at 100 ks with its noisy test of about 120 draws.
New, D90 (Alistair, 1 Dec 16:05): the map covers all the survey's observation lengths.
1. Spans 20, 30, 50, 75, 100 and 130 ks (the survey's range is 17-136 ks), each on the same periods (0.05-100 d, 10 values) and lambda grid, with the same parameter-free model. At each span, use the arms the pipeline actually runs there; say which (the stacked M and segment lengths, the orbit bank's segments, (d)'s window only above 120 ks).
2. Noisy checks at two of the new spans, about 30 and 75 ks: about 60 draws each, over 2 periods (one below 0.1 d) and 3 lambdas, under the same rule, committed before scoring.
3. Figures for the paper: (a) the summary, lambda_50 (50% detection) against orbital period, one curve per span, with one panel per arm and one for the union, noisy test points overplotted where they exist; (b) the full period x lambda map for each span, as a supplement.
4. Price the whole of D85 plus D90 from your measured rates. Alistair approved about 60 core-h in all; tell me if it would go over 65. Order: 130 ks, then 100 ks, then the new spans from long to short.
5. Report only, after the 130 ks model and only if it costs at most 3 core-h: estimate what a better refinement would recover at 0.12 d (for example refining around the best reachable cell, or more coarse candidates), including the threshold rise, since a better optimiser also finds higher noise peaks. Your code test gave P_det 0.087 / 0.274 / 0.552 against 0.163 / 0.463 / 0.794 for an ideal refinement. Alistair decides afterwards whether this matters before the tag.
Each sbatch needs Alistair's yes in this terminal, to the exact command. Post a board report right after each sbatch and when each job ends (D84). Update your checklist line, and end with the rule-12 report.
