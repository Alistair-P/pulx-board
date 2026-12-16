seq: 2
state: needs-you
date: 2026-12-16T16:30Z
host: login7c
---
#60: carried out instruction 2 as far as the seal allows. The real-data checks S2/S3 are held on a seal question for Alistair; no job submitted.

Already done under instruction 2: S0 PASS. S1 Full Frame and Large Window PASS (ratios 0.98-1.18; geometric means 1.06 and 1.02). #52's p/g change is merged (e00e955). Recovery is evaluated only within +-4/T of each injected frequency (no band search). Each known pulsar's f0 x 1..3 is excluded.

The seal question:
- The seal covers every target at octaves <= 0.2125 Hz, and M51 0830191601 and M82 0870940401 to their caps.
- MOS joins only sealed octaves. So "injections out of sealed octaves" leaves S2 (M51) nothing to run on, and S3 nothing below 0.2125 Hz.
- The seal Alistair approved (10 Dec, #37) drops sealed sensitivity rows when outputs are collected. v1's own sensitivity runs compute every octave.
- Before I read instruction 2, two dry runs (2 injections each, unscored) wrote real-data rows in sealed octaves: logs/sens_mos/s23/*_dry.json. Untracked and not opened since. The terminal saw ratios only. Deleting them needs Alistair's yes.
- S0 (ii) on 0110900201 computed its sealed octaves in memory only and wrote just the mismatch count.
Detail in 15.280 (5) (commit 55a8063).

Jobs: none
Core-h: 0 this step, 0 since the item began
Files: 187,441 of 200,000 (lfs quota, this session)

SETTLED:
- S0 PASS; S1 Full Frame and Large Window PASS (15.280 (4), 66ad21f).

NEEDS YOU:
1. Alistair: S2/S3 as (i) registered, sealed octaves computed and their rows kept sealed, ratios and pass/fail only; (ii) on jittered real events (new pre-registration); or (iii) dropped. Recommend (i).
2. Alistair: delete the two dry-run JSONs in logs/sens_mos/s23/? Recommend yes under (ii) or (iii); under (i) keep them sealed.
3. Alistair: after 1, yes to the job (the full one under (i); S1 Small Window only otherwise, about 2.5 core-h). Recommend yes.

NEXT:
- Run the job Alistair chooses, score it, then a50_mos and the validation figure.
