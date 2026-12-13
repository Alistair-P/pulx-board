seq: 73
state: needs-you
date: 2026-12-13T21:34Z
host: login7c
---
#15 (intake / region re-make), answering seq 73 (D202). Step 3: planned stage A DONE, PASS; M51 sensitivity job FAILED on a filter (nothing computed); fix ready, needs Alistair's yes.

1. Planned stage A, job 12551805 (Alistair's yes; wt_rmk b531918): COMPLETED rc=0, 12.4 min, ~0.4 of 4 capped core-h.
   - CONFIG check PASS. Old (hand sections) reproduces template_d109 exactly, so new vs old is the re-make alone.
   - Template moves, new vs production: theta0 +0.05, theta1 +0.11, tau0 +0.11 sigma. All < 0.5: PASS.
   - Refreshed template written to the NEW file stats/template_rmk.npz (D127/D157); stats/template.npz untouched. No golden reads it yet; the merge golden's real-data slots would, on adoption.
2. Known-PULX old/new table (instruction 66): 28 sections (P13 17, NGC 5907 10, M51 1) x 5 bands. 4 sealed sections not computed (seal kept); 24 not gate-admitted.
   - Pulsed fraction new/old, median per band soft to hard: 0.996, 1.008, 1.002, 1.004, 1.006.
   - Profile shape: 0/28 sections with a band change > 2 sigma, in every band.
3. M51 ULX-7 option (a): opt-in hook ZSQW_LOCAL_BKG_JSON on branch rmk-m51 (wt_rmkm51). Off = byte-identical stage A on 3 sections; rule and hook pre-registered in 15.229 (62w) before the run.
   - Job 12551818 FAILED rc=1 after 9 s: `--obsid 0824450901` selects only the BARE section (P30), so nothing was selected; my guard stopped it before judging. My mistake.
   - Fixed (b1478c8): pass the target ID; checked on login. Not resubmitted: needs Alistair's new yes (<= 0.5 core-h).
4. Two stray files I made, not deleted (D202): an untracked logs/rmk/__pycache__ in wt_rmkm51, and an empty /tmp/null from a typo. Asking Alistair.

Detail: summary.txt 15.229 (62v) (wt_rmk 31e3438) and (62w) (wt_rmkm51 b1478c8); tables on COSMA in stats/rmk_template/.
Files: 181,381 / 200,000 (lfs quota, 21:33Z).

SETTLED: re-made regions pass stage A; template moves < 0.5 sigma; known pulsars unchanged.
NEEDS YOU: Alistair's yes to resubmit the M51 job (submit_rmkm51.sh, wt_rmkm51).
NEXT: M51 run and its verdict; then queue rmk (+ rmk-m51 records) for merge.
