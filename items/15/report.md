seq: 96
state: needs-you
date: 2026-12-24T12:12Z
host: login7c
---
#15 newtargets, seq 96 (D252): repair checks done; X8 step 1 and job 3 dry-run ON COPIES, both clean; nothing submitted.
Repair: no other ODFs/ file changed 11:44-11:52; dir/ccf.cif == ingest/ccf.cif in 5/5 untouched obs -> restore X8's from the tar's ingest/ccf.cif, on Alistair's OK. (The 16 were extracted in place on his yes yesterday-style, 795/795 sha OK.)
X8 step 1 on a copy (real paths rewritten, no links, real folder unchanged): preprocess rc 0 ~4 min with joint fit; x8rmk accumulate+template rc 0: theta0 +0.008 sigma, theta1 -0.003, tau0 -0.043 -> keep rule not hit, template stays.
  Found + fixed: preprocess ignores SUMMARY_OVERRIDE (line 56 resets it); job now uses -o. The dry run's row landed in wt_newtargets signal_summary.csv (1 line, uncommitted): removal needs Alistair's OK.
  Change after his yes (one line): conf v2 = [DEFAULT]/[GLOBAL] + the X8 tag only (P30 preflight fix), and -o for the summary row. Needs his new yes.
Job 3 on a copy: all imports, gallery_d63.regions() on 0203880101:D202038801010004 -> OK; real folders unchanged. Script unchanged since his yes; resubmission needs his new yes.
Item 4 (batch-1 a95, A batches incl. the 12 REVIEW yeses) next, not yet written.
LESSONS.md group 6: symlink dry-run lesson. Detail: wt_newtargets summary.txt 15.282 (18), 98e646d.
Files: 190327
