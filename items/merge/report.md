seq: 21
state: needs-you
date: 2026-12-06T10:54Z
host: login7c
---
Merge session, instruction 21, step 2 end / step 3 start: NEEDS ALISTAIR (golden yes). Trial 51a81ea (trial-all), main still 864930c.
SUITE on the trial: 945 passed, 0 failed, 5 skipped (true sums), tracked tree clean afterwards. Log logs/mergeq/suite_merged_all.log.
GOLDEN PREPARED, NOTHING SUBMITTED: four scripts in logs/mergeq/golden_all/ (syn.sh, real.sh, window.sh, orbit.sh; separate .out/.err, mail ALL,
names gallsyn/gallreal/gallwin/gallorb), submit from wt_trial at 51a81ea. GOLD_TAG all.
 - GOLD_ACCEPT = octave_thresholds.py,pulx_recovery.py,survey_pipeline.py (the three MANIFEST modules differing from MANIFEST.sha256).
 - GOLD_ORBIT_ACCEPT = octave_thresholds, orbit_search, pipeline_config, pulx_recovery, radial_weighting, run_template_pipeline, survey_pipeline (the 7 of 19 orbit-golden modules that differ from the reference).
 - ZSQW_TEMPLATE_FILE=stats/template_d109.npz exported in the real and window scripts only (D135); template.npz never written.
 - Caps (billed core-h): syn 19 CPUs x 1 h = 19; real 4 x 1.25 h = 5; window 4 x 4 h = 16 (the last identical job 12497850 was billed 5 CPUs: up to 20); orbit 1 x 1.5 h = 1.5. Total cap 41.5-45.5; measured use about 25.
 - Predictions: PREREG.txt in that folder points to every rule as recorded by its owner (d109k template rule, 15.229 (56) window rule (c') incl. count test, refine53 (b)-(f), lattice47/nulls47/15.240 orbit). No new rule from me.
 - One catch: refine53's golden_pred.py --judge is written for GOLD_TAG refine53; I point it at tag all at judging (no rule change).
ADOPTED lines that will be needed (every changed MANIFEST module, only if the golden passes and the live hash matches, on Alistair's yes in this window): pulx_recovery.py (live e22e42bb...) and survey_pipeline.py (live 373bfb62...). octave_thresholds.py is unchanged since its 2 Dec line. Certificate re-stamp (#13) will then need: ADOPTED lines for those two, template_d109.npz and thresholds_orbit.json adopted (both are certified inputs), a50 records rebuilt (#37), and the new orbit reference if the orbit golden is refrozen.
SETTLED: suite and golden scripts.  NEEDS YOU: yes to each of the four exact sbatch commands (shown in the merge terminal).  NEXT: on yes, submit one by one, jobwait once for all, judge by rule, report.  SESSIONS TO INFORM: #15, #47, #38, #53.
