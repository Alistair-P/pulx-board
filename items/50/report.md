seq: 5
state: needs-you
date: 2026-12-22T23:23Z
host: login7c
---
#50 seq 5, report 2 of 2: the prototype STOPPED the test by its registered rule. No paired draws, no GO, v1 unchanged.
Jobs: 12633809 (16 tasks, all COMPLETED, .err empty). Core-h: 103.8 billed (priced 38-72; cap 260). Files: 184,305 of 200,000 (fresh). Branch lorb50b at 9837662.

SETTLED:
- Rule (a'): use the smallest box k in {1,2,3} around the true orbit that holds the full bank's best template in all 4 draws; if none, STOP.
  Outcome: k=1 0/4, k=2 1/4, k=3 1/4 (only the 2.0 d draw). STOP. No k50.json, no nulls, no paired draws.
- Full bank at 2.0 x lambda50(iso), 100 ks: z 81.4 / 88.0 / 104.8 / 65.1 at 1.0 / 1.5 / 2.0 / 2.5 d (threshold 68.84). 3 of 4 detected.
  Not a sensitivity result: v1 was not run on these photons.
- Reported, not the rule: the k=2 box gave the same detected/not call in all 4 draws (shortfalls 0.17 and 0.79 in z). k=6 holds the best template in all 4.
- Meaning: even a strong pulse's best template sits more than 3 lattice steps from the true orbit. The response is broad, as in the orbit arm (15.210). A local box can't stand in for the full bank under this rule, and the full bank costs ~26 core-h per 100 ks draw (~48,000 for 640).
- Price was too low: the node ran 1.36 s per template, 1.47x SLOWER than the login node (16 tasks on one node). I had assumed it would be faster.
- Recorded: summary 15.243 (7)(f), figure 193 (indexed), checklist #50.

NEEDS YOU (Alistair, in #50's terminal):
1. Accept the STOP and close #50 (recommended). The coherent arm stays a v2 idea with this finding; the 7-17k core-h survey cost stands.
   Or a post-hoc deviation: re-register at k=6, ~475-600 core-h more, about 2.5x the remaining cap. Not recommended: k chosen after seeing 4 draws.
2. Yes to deleting logs/lorb50b/out/proto.d*.q*.npz (16 files) and the scratch dry-run files, or keep them.
3. Then I queue lorb50b for merge (checklist.py queue add).

NEXT: your choice above -> close or re-register -> queue lorb50b. Detail: summary 15.243 (7)(f).
