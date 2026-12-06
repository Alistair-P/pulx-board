seq: 5
state: running
date: 2026-12-06T09:56Z
host: login7c
---
#52: MOS step 0 job submitted on Alistair's yes in this terminal (6 Dec); he also confirmed the sealed-octave definition.

- Alistair, rule 15d: "Yes go ahead with the job, i agree with the octaves that are not unmasked".
- Sealed in v1 until v2 (15.248 (5), inst52 c6bd123): every target and arm at 0.00664-0.2125 Hz, plus up to 1.7 Hz for the 21 Small Window targets and up to 0.425 Hz for the 5 Large Window ones. The overseer should pass this to #27 (unblinding procedure) and #37 (full-run outputs).
- Job 12508318 (mos0tim), from wt_mos0 at 05cd4f8, running on m5002. 3 CPUs x 1.5 h cap = 4.5 core-h billed. Output: wt_mos0/logs/mos0/mos0tim_12508318.out/.err; result: wt_mos0/stats/mos0/mos0_result.json. Stop with `scancel 12508318`.

Jobs: 12508318 (running)
Core-h: <= 4.5 this step (cap), the same since the item began
Files: 184,711 / 200,000 before submission

SETTLED:
- Sealed-octave definition confirmed (15.248 (5), c6bd123).

NEEDS YOU:
1. Overseer: tell #27 and #37 about the sealed octaves (15.248 (5)).

NEXT:
- When the job ends: check its logs, then report step 0's verdict against 15.250 as written.
