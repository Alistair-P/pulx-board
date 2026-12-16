seq: 4
state: running
date: 2026-12-16T14:28Z
host: login7c
---
#59 session 59: X-2 v1 intake STARTED now, on Alistair's call (chat, 16 Dec: "No lets run it now"), not post-tag.
- Job 12572506 (x2int59, his yes to the exact command). It runs preprocess.sh -a -n -y on the 16 bare X-2 sections
  that have pn_clean.fits but no products. Analysis only: no search, no qa_obs, no survey run, tags untouched.
  One ANALYSIS_ONLY row each goes to the tree's signal_summary.csv.
- It runs from a NEW worktree off main: wt_x2intake59, branch x2intake59, 70c43a1 (main 42075ad + the job script).
  The rows reach main via the merge queue. The 3 other X-2 sections already have rows (15.229 (55)).
- Pre-flight: 0 errors on the 16; the 24 warnings are about tag sections. Nothing overwritten: no -f, and the dir/
  folders held no analysis products.
- After the merge, from main: qa_obs + a50 per observation (#37), red records (#38), then --list. NOTE for #13:
  these production rows change inputs the certificate hashes.
- Also from #59: 15.279 (15) explains why Alistair's HENDRICS run missed 0401: --fast reaches only +-16/T^2 in fdot
  around 0. (16) pre-registers the REMAINDER search of 0401/0601 (W1+U1, Bonferroni, 1000 nulls; Alistair granted
  +100 core-h). Its pricing pilot is running on login (1 thread); that sbatch follows for his yes.
Jobs: 12572506 (running)
Core-h: <= 2.5 this step (1 CPU, 2.5 h cap); item total ~19.9 + this
Files: 180972 (lfs quota, fresh); about 300 expected from the intake
SETTLED: intake job submitted; HENDRICS diagnosis (15); remainder pre-registered (16).
NEEDS YOU: nothing until the job ends. Then the merge queue entry for x2intake59.
NEXT: remainder pilot -> sbatch for Alistair's yes; intake result report when 12572506 ends.
