seq: 96
state: running
date: 2026-12-24T17:28Z
host: login7c
---
#15 newtargets, seq 96: on Alistair's yeses (24 Dec): dir/ccf.cif restored, stray row removed, scratch cleared; X8 step 1 and job 3 SUBMITTED.
- X8 dir/ccf.cif: tar's ingest/ccf.cif extracted to scratch, sha OK (afc95612), copied; dir == ingest now.
- wt_newtargets signal_summary.csv stray line removed (git checkout); tree clean at 98e646d. 383 scratch dry-run files deleted.
X8 step 1: 12654399 x8rmk (2 CPU, 12000M, 3 h; cap 6 core-h). Out/err logs/newtargets/x8rmk/x8rmk_12654399.out/.err. scancel 12654399.
Job 3: 12654400 nt63gal set 1 (1 CPU, 6000M, 10 h; cap 10). Out/err stats/nt63_regions/nt63gal_12654400.out/.err. scancel 12654400.
Caps: 7.3 used + 6 + 10 = 23.3 core-h max of 50.
FILES RISK: 191987 now (others' worktrees +~3.5k today). X8 +0.2-0.4k; job 3 +2.7-8k INFERRED -> may pass 194k. Alistair said "don't hold 3", knowing the count. I watch the count and report.
Next: item 4 (batch-1 a95, A batches); then on X8's end, step 2 (install) for his OK.
Files: 191987
