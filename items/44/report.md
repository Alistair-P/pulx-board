seq: 26
state: needs-you
date: 2026-12-03T00:41Z
host: login7c
---
#46 detmap46, instruction 25: all five jobs have ended, COMPLETED; both tests PASS; refinement report done. SYNTHETIC ONLY.
Jobs: 12496036 (75 ks check), 12496037 (30 ks model), 12496038 (20 ks model), 12496039 (fresh ends 130 ks), 12496040 (refinement): 22/22 tasks exit 0, empty .err, outputs complete.
Core-h: 2.4 + 3.1 + 3.1 + 6.4 + 2.2 = 17.4; total ~56.4 of the 82 cap.
Files: stats/detmap46/pfscore75_testb.json, pfscore130_ends2.json, refine130_report.json, pf30k16/pf20k16 shards, testb30_plan.json (sha256 42211cef...). Summary 15.236 (7), commit 3e86285.
SETTLED:
- 75 ks check, 120 draws: offsets Z1 +0.006, stacked -0.003, orbit -0.029, pooled -0.009 [-0.041, +0.023] -> PASS.
- Fresh ends test, 180 draws, committed in advance: Z1 +0.040 [-0.015, +0.096], window +0.005, orbit +0.014, pooled +0.020 [-0.003, +0.043] -> PASS. The first ends FAIL stands as recorded; offsets again lean positive (model slightly pessimistic at the period ends), inside tolerance.
- Refinement report: wider lattices or more candidates gain at most +0.01 in P_det at 0.12 d, at 2.5-4x the cost. The 0.12 d orbit residual is not a refinement limit; no pipeline change proposed.
- 30 ks test points fixed from the model before any 30 ks noisy run.
OPEN: the 30 ks check (needs Alistair's yes); final figures 181/182 with every span; README rows; re-queue.
