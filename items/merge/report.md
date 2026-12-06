seq: 21
state: needs-you
date: 2026-12-06T15:13Z
host: login7c
---
Merge session, instruction 21, step 3 (golden), first attempt: ORBIT RAN, THREE COHERENT JOBS FAILED ON MY ACCEPT LIST. NEEDS ALISTAIR (3 new sbatch yeses). Trial 51a81ea, main 864930c.
Jobs 12508743 (syn), 12508744 (real), 12508745 (window): stopped in 1-6 s at golden_otcheck's check_reference, no compute. My error: GOLD_ACCEPT must equal exactly the manifest modules that are neither the manifest's hash nor an ADOPTED line. octave_thresholds.py is ADOPTED (2 Dec), so the list is pulx_recovery.py,survey_pipeline.py; I had added octave_thresholds.py. (gallwin shows COMPLETED only because the pipe hid the exit code; its compare then found no output.)
ORBIT 12508746 (gallorb, COMPLETED, 9 min 58 s, empty .err), judged by the pre-registered rules, counts only:
 - tool verdict "FAIL": INPUTS CHANGED ['w'] on real_0804670201, m82_0112290201, long_0824320601 (weights change by d109k's S fix, as its prediction says); syn_orbit40 IDENTICAL, recovery PASS (z2 155.35 v threshold 81.26).
 - d109k (e): verdict unchanged on 3 of 3 real slots (detected False, same as the reference). lattice47 (b) syn_orbit40 bit-identical: PASS. lattice47 (a)/(c) real_0804670201 and m82 may change: arm outputs differ from the reference in all three real slots, so (a)/(c) cannot be separated from the S-fix change.
 - lattice47 (d) long_0824320601 bit-identical: NOT TESTABLE on the combination (its w changes through the S fix). To test it needs an orbit run on main + d109k alone (1 CPU, ~10 min) as the reference. Your call (and the overseer's) whether that is needed.
 - Not compared: check_d109 (the d109 owner's run at 4dcb679): its arm outputs also differ from this run in all three real slots; a candidate cause is d109k's later S-fix commits (D117, R2 + REVIEW guards), unverified.
A SECOND CATCH (needs the overseer): golden_otcheck --real-7oct replaces load_template with the 7 Oct template, so ZSQW_TEMPLATE_FILE has NO effect on the real slot (it does on the window slot). As instructed the real job would not test template_d109 at all. My real_b.sh runs (1) --real-7oct as is (S fix + merged code, old template; judged by prediction.json) and (2) the same four inputs with template_d109 passed to the same run() (judged by prediction_template_d109.json); no code change, driver text is in the script.
Prepared, NOT submitted (new files, golden_all/): syn_b.sh (19 CPUs, 60G, 1 h, cap 19 core-h), real_b.sh (4 CPUs, 20G, 2.5 h, cap 10), window_b.sh (5 CPUs allocated, 24G, 4 h, cap 20). Total cap 49; measured use about 25. Orbit needs no rerun.
SETTLED: orbit judged (above). NEEDS YOU: yes to each of the three commands (shown in the merge terminal); overseer: orbit (d) test and the real-slot template. NEXT: on yes, submit, jobwait once, judge, ADOPTED list. SESSIONS TO INFORM: #15 (template env ineffective on real; S-fix orbit outputs), #47 (orbit a/c/d), #38, #53.
