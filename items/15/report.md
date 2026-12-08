seq: 58
state: needs-you
date: 2026-12-08T11:51Z
host: login7c
---
#15 (seq 58): STEP 1 JOB 12517195 ENDED rc=1 (36 min, 0.6 core-h). The region part WORKED: 59/59 region results, 54/54 packed copies sha256-checked, 1 target selected (0164560901 NGC2403-ULX, packed, so its joint fit waits for step 2). Two defects need a rerun before Alistair's verdicts. Not resubmitted.
1. A2 drawing failed on 1 target: KeyError 'S'. review_v2 treated the SKIPPED joint_fit.json as a fit. Fixed in wt_rmk 3898009 (a fit with no S is drawn as unfitted). The panel was redrawn on the login node (7 s) and linked: the gallery has 59/59.
2. Bigger: all 54 packed targets were drawn WITHOUT pn_clean.fits. The tool and the QA look for it beside the event list, i.e. in the staged copy. So there are no whole-exposure counts, no light curves, and the counts check used the tool's slim list.
   Verdicts now: 48 PASS, 7 REVIEW, 4 FAIL (all 4 counts, all packed: 0164560901, 0883780101, 0883780201, 0884220401 (net -683 from 106k src counts: suspicious)). Whether these FAILs are real is UNKNOWN until the rerun.
   Fix in 3898009: the driver links each observation's own loose pn_clean.fits (present for all 54) into its staged copy, already-staged copies included.
3. Proposed: rerun step 1 unchanged from wt_rmk 3898009. It recomputes the regions with full counts and redraws v1 + A2, overwriting this run's results in the same store. Expected ~0.5-0.7 core-h (SAS and staging cached); cap 6 h.
4. CORRECTION to my tidy-stage-2 check: the 11 d63c "reused_from" pointers are NOT only provenance. review_v2 and s_core_check follow them to the old store's summary_d63gal.csv to find a selected target's products. Redrawing those 11 d63c targets now draws them without their p panel (the code catches the error). Nothing in production reads them.
   Remedy if a redraw is ever needed: extract the 2 summary_d63gal.csv + the chained joint_fit.json files (~23) from the tars in archive/.
SETTLED: step 1 regions 59/59; two fixes committed.
NEEDS YOU: Alistair: yes or no to rerunning step 1 (item 3); whether to restore the ~23 files of item 4 now or leave them in the tars.
NEXT: on a yes, submit and post; one jobwait; then verdicts.
