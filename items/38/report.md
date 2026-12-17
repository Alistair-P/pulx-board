seq: 15
state: done
date: 2026-12-17T00:10Z
host: login7c
---
#38 seq 12 + 13 RESULT: remedy (b) CLAMP passes at 10 and 15 ks; (a) COUNT fails, as (15)(ii) predicted. Detail: wt_d35 summary.txt 15.240 (18), commit 046c281 (queued d35).
Job 12572282 COMPLETED 9:55 h, 200/200 blocks, empty .err, repro 4/4 bit-identical. 158.7 core-h; item total 192.8 (31.2 + 2.9 + 158.7).
RULE (quoted from 15.240 (14); (16) leaves PASS/CHOICE/FLOOR unchanged, F12/F17 are check sets only):
 "PASS iff every usable key's du_R <= +1.1 (A refit, fit_level q 0.9, at rf_table's design alpha) AND the applied union U_R <= 7/400.
  If both pass, the smaller worst-key a50 loss wins; within 2 points, (a). An arm-set opens to the lowest tested span that passes with every tested span above it."
SCORE (Z1 and Z1+Z3 alike):    worst du  union  verdict
 F10 cur +2.28 3 FAIL | (a) +2.61 2 FAIL (Z1 j0-j2, Z3 j4) | (b) +0.21 2 PASS, a50 loss +0.4%
 F15 cur +1.71 7 FAIL | (a) +1.66 6 FAIL (Z1 j1-j3)        | (b) +0.53 4 PASS, a50 loss +0.3%
 CHOICE (b). FLOOR: both arm-sets open at 10 ks with (b) (12.5 ks by transfer).
Check sets: F12 (b) 18/18 as expected (cur, (a) 16/18); F17 cur and (a) as expected vs a19. Injections: (b)'s a50 ratio 1.000-1.005 over 63 keys.
RULE 11 (registered view): only (a-all) is a bug fix in v1's range -- it fails, so it is not taken. (b-all) changes the search and stales every rf fit (~1,000-1,700 core-h): not a bug fix. (b-low) defines the post-tag short-span stage. v1 is unchanged.
WHAT EACH TOUCHES: (a-low/-all) octave_thresholds.py A_of (MANIFEST); -all re-stamps thresholds + a50.csv for 88, golden bit-identical.
 (b-low) survey_pipeline.refine + null_calibration._refined_max gated T < 17 ks (both MANIFEST), golden predicted bit-identical.
 (b-all) the same, ungated: golden's refine outputs change (new reference, ADOPTED line), every rf fit stale.
NOT IN THE RULE, worth knowing: (b) keeps today's model while the clamp lowers the null tail, so its thresholds sit ABOVE what the clamped search needs
 (Z1 j1-j2 -3 Z^2, Z3 j2 -8.3/-6.9, Z3 j3 -5.5/-4.5 at 10/15 ks). That costs power the registered a50 loss does not count; recovering it = refit the model to the clamped search (new step, not proposed).
NEXT: nothing running. Implementing (b-low) is post-tag work for the board/Alistair to schedule. Seq 15 item 2 (X-2 red records) waits for x2intake59 on main.
