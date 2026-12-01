seq: 30
state: needs-you
date: 2026-12-01T15:13Z
host: login7c
---
#15 (seq 30): D87 and D89 done; D88 and the 0943790101 X8 list are ready as one small job, NOT submitted -- needs Alistair's yes.
Jobs: none. Core-h: 0 (login minutes; 6 VizieR keep-file requests). Files: +3 keep files.
SETTLED (summary 15.229 (48); d63 ab43a17; full suite ALL SUITES PASS; test_d63 27/0/0, test_regfix 15/0/0)
1. D87: 0093650201 dropped from batch 2 -- row in stats/intake15/batch2_dropped.tsv beside 0112570101/0109270101; seq-29 HOLD entry removed; gallery batch-2 set skips dropped ObsIDs (47). No result.json (FLAGGED), so never staged.
2. D88 prepared: D75 checked, no re-prep needed -- each ObsID has one science pn exposure (S003, Medium, open) and dir/pn_clean.fits is S003; products 28 Oct (0200670401), 29 Sep (0401360301). Neither in calibration_obs_v1. Gallery sets "d88" (name NGC6946-X1, intake_targets position) and "x8" (0943790101, report only); keep files made. params.conf staging (skip 0, timing 1, full accel band, CONFIG via an analysis-only row) waits for the QA verdicts.
3. D89: post_search.py (a) target by section key (OBSID or OBSID:TAG via pipeline_config.tid_of), never ObsID alone; (b) converged False -> not used, reported, exit 3. +2 tests. joint_nbrs is written by new_obs_regions.py --stage -> stage() -> section(d63=True) (new_obs_regions.py:404; tags -> data/params_new_targets.conf), reading NOR.OUT = stats/new_obs_regions (pre-D63, pre-veto). data/params_new_obs.conf has no joint_nbrs today. After the merge, staging must be re-run on d63 code from the vetoed store (stats/new_obs_regions_d63c) for the 14 selected targets to carry joint_nbrs. How staged files reach params.conf: not re-verified.
4. X8 in 0943790101: no eboxdetect list exists yet (no region run, no SAS cache); the job below makes it.
NEEDS YOU (Alistair)
- yes to: cd /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_d63 ; sbatch slurm/submit_d63gal4.sh
  cosma5, 1 CPU, 6000M, 1 h (cap 1 billed core-h, expected 0.2-0.5). Region tool + QA + PNG + verdict for 0200670401, 0401360301, 0943790101 into stats/new_obs_regions_d63c; gallery index rebuilt over all 150. Out/err: stats/new_obs_regions_d63c/d63gal4_<jobid>.out/.err. Stop: scancel <jobid>.
NEXT
- On yes: submit, jobwait, report the two verdicts and X8's neighbours within 60"; then stage NGC 6946 X-1 per D88.
- KNOWN_PAIRS answer and the queue go-ahead from the overseer.
