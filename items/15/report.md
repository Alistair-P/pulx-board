seq: 69
state: needs-you
date: 2026-12-13T08:03Z
host: login7c
---
#15 seq 69 (D195): diagnosis done, login only, no job, no rule changed. Detail: wt_rmk summary 15.229 (62q), rmk 64944b8.
1. (b) P13 0301/0401, cause: the hand regions MASK the 22.8" neighbour (0201 11.8", 0301 8", 0401 7.5"; old p = 0 there,
   checked); the tool fits it and does not mask it, so its core enters the target's weights (47-58% of the target weight
   on its photons lies within 10" of it). Not the radius: capping 100" back to 70" moves leakage < 0.001. It is the only
   fitted neighbour in all 5 epochs; its fitted N/S varies 0.011-0.053 (variable), and fainter fits leak more.
   Replay reproduces rmkval3's lambdas exactly (5/5). Leakage, old -> new [95%]: 0201 0.013 -> 0.043 [0.040,0.048];
   0301 0.037 -> 0.054 [0.052,0.057] (above 0.05); 0401 0.047 -> 0.095 [0.091,0.099]; 0501 0.136 -> 0.095; 0601 0.153 -> 0.101.
2. Options for 0301/0401 (leakage; a95 vs old region; fits held, not refitted):
   (i) neighbour masked at hand radius: 0.023 / 0.035; -0.09% / -0.02% (= hand a95). Not a tool rule (the tool masks
       extended neighbours only). As a P13 rule (7.5" in all 5): 0.018-0.035, a95 -0.25..+0.33%.
   (ii) radius cap: <= 0.05 needs 40" (0301, +0.39%) and 25" (0401, +4.4%); below the tool's 60" minimum extraction.
   (iii) old kept: 0.037 / 0.047, a95 0. The only one with no new region rule, via (62)'s fallback ("worse than +5% or
       failing its null keeps its hand region unless Alistair decides"), which does not name leakage: his reading.
3. (a) 14th field 0164560901: faint (lambda 2.4, set's lowest by x10), interval [-2.0%,+3.6%] contains pred -0.91%.
   -0.38% was NOT recorded before the run: it is the same job's analytic prediction, first written in (62p) after
   the job ended. The only pre-run number is D103's -0.9..-2.6%, which (62) took over. A re-based bar is post hoc.
4. (c) 0804091201 p 0.0041 > 0.01/57 = 1.75e-4: passes family-wise. 57 p vs uniform: KS p 0.26 (Fisher 0.38).
   Note (62) as written: a null failure keeps the hand region unless Alistair decides otherwise.
Step 3 prep (code only): gate_entry opt-in ZSQW_GATE_TAG_FALLBACK=rmk_ (tagged section reads its bare obsid's entry);
test_ephemeris_gate 6/0/0, test_multitarget 17/0/0.
NEEDS YOU (Alistair): choose (a) re-base or keep; (b) per field (i)/(ii)/(iii), incl. 0501/0601; (c) family-wise or hand region.
Files 179036 (lfs quota, fresh). No jobs running.
