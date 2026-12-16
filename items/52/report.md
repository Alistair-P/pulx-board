seq: 32
state: needs-you
date: 2026-12-16T21:26Z
host: login7c
---
#52 (MOS window 1) -- instruction 32 + job 12574370
1. Job 12574370 (jittered M51 check, 15.271 (46)): FAIL.  A load PASS, B run PASS, C pn-alone == pn survey FAIL, D MOS record PASS.
2. C failed in ONE place: tier T1 (0.0066-0.027 Hz), refined Z1 list.  Z3, deep list, thresholds, red rows equal; T2, T3 equal on everything.
3. The deep list holds the same refined values and matched, so the difference is the list's ORDER or a report-only field
   (peak zoom, score, threshold flag) -- INFERRED, not measured.  Criterion stands; no reinterpretation.
4. Diagnosis pre-registered (15.271 (52), ad32dda): rerun T1 only on login (~35 min, 2 procs), report which fields differ,
   names and counts only.  Waits for Alistair's yes.
5. Instruction 32, the deep-field background (15.271 (50), 489be5a):
   - The 31-32% cut on 0883550101 is a ring at the field edge (cut fraction 0.72/0.45/0.08/0.01 by vignetting quartile;
     0.01-0.02 inside 9 arcmin).  Cut events as hard as kept ones: not sources, the model.
   - Cause: one-part model (rate x vignetted exposure) under-predicts unvignetted particles at the edge.
   - USABLE for the search (weights only; null unchanged) but BIASED: source-region background likely overestimated (inferred).
   - The 20% rule doesn't fit deep fields as a source-crowding test; it is measuring the model mismatch.  Fix the model
     (counts = a x exposure + b x area), not the rule.  Needs pre-registration and Alistair's yes (touches #61 mos_reduce, #52 mos_weights).
6. D63 gap (15.271 (51), from #15): no MOS module reads the neighbour fit.  Rule until fixed: MOS does not join a D63 target
   (1 IN, 20 PENDING).  Refusal goes into survey_mos next.
Jobs: 12574370 COMPLETED 0:0, 1:47:34, guard 0 REFUSED, .err empty.
Core-h: 17.9 billed (10 CPUs x 1.79 h); est. was ~30.
Files: 189909 (fresh lfs quota).
SETTLED: background call (usable, biased, fix the model); D63 rule; (46) verdict FAIL recorded.
NEEDS YOU: (a) yes to the T1 diagnosis run on login; (b) pre-register the two-part background fix?
NEXT: D63 refusal in survey_mos; diagnosis on yes.
