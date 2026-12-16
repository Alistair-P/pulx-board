seq: 3
state: done
date: 2026-12-16T19:16Z
host: login7c
---
#60 (MOS window 2, step 6): DONE. Every pre-registered check passes; the MOS-aware a50/a95 is built and validated.

Alistair's answers, given in my terminal (these override instructions 2 and 3, rule 15d):
- Seal option (i).
- Yes to job 12573140.
- Yes to deleting the two dry-run JSONs. Done at 16:32, before instruction 3 asked to keep them.
- RATIO2 (the prediction that counts spreading's lower MOS noise, #52's finding) is the rule for future checks. This job's verdicts stay on the registered rule.

Job 12573140: COMPLETED 0:0 in 1 h 02 min, 5 CPUs, 5.2 core-h billed (cap 17.5). Guard: 0 writes refused.

Results (RATIO = measured gain / predicted gain; geometric mean over octaves; all inside the bands):
- S0: identical to v1 with no MOS. PASS.
- S1 synthetic: Full Frame 1.06, Large Window 1.02, Small Window 1.04. 18 of 18 octaves in band. PASS.
- S2 M51 ULX-7: flat pulse 1.00, template pulse 1.03. PASS.
- S3: M82 X-2 0.96 / 0.99, 0600660501 1.02 / 1.05, 0657801601 1.10 / 1.06 (flat / template). PASS.
- With RATIO2 the high ratios at frame-smeared octave tops go away (S1 within ~5% of 1, real targets within ~15%).
- M51: a50 with MOS is x0.70-0.79 of pn alone in every octave to 1.7 Hz. That's the optimistic end, because M51's MOS source level is ~30% high (15.266).
- M51 is sealed: its absolute a50/a95 and the a95-cut result are kept in the file only.
- Validation figure 189 (189_sens_mos_gain.png).
- Full test suite: 1000 passed, 4 failed. The 4 are the three re-make tests main fixed in 35cf473; this branch is based on mos5a, which is older.
Detail: summary 15.280 (4)-(11).

Jobs: 12573140 (done)
Core-h: 5.2 this step, 5.2 since the item began
Files: 188,270 of 200,000 (lfs quota, just now)

SETTLED:
- #60 step 6 PASS (15.280 (11), b6d103e). Checklist set to settled. Not queued: it merges after the v1 tag, in the MOS round.

NEEDS YOU:
1. Overseer/Alistair: fold sens_mos into survey_sensitivity at step 7 (certified-file change, after the tag), and run production a50 with MOS at step 8 (priced then)? Recommend yes.

NEXT:
- Nothing started. After the tag: queue mossens with the MOS round.
