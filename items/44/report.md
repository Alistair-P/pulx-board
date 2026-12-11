seq: 36
state: done
date: 2026-12-11T11:41Z
host: login7c
---
Rule-12 report, D165 (#57), closing per D184. The study is settled; no further work proposed.
Done for seq 36:
- (1) and (2) are not pursued, as D184 says (the 100 ks v20 test and the full alpha x4 map).
- (3) phys165 is queued for merge at 27b4c2e: summary 15.270-15.274, the logs/phys165 scripts, slurm/submit_phys165{,b,c}.sh,
  and one line in detmap46.py (a PF_OUTDIR env override; the default path is unchanged). Manifest: none. Golden: not needed.
  DEVIATION: the stats are NOT in git. .gitignore carries Alistair's rule (3 Nov): "/logs/** ... data and run output
  there stay out", and only .py/.sh files are tracked there. I did not force-add (d35 did, for one score json). The results
  stay on COSMA in stats/phys165/; copies of the 14 small result files (0.7 MB) are in logs/phys165/results/, untracked.
  If the stats should be in git anyway, Alistair's call: git add -f logs/phys165/results.
- (4) The exact rm has been shown to Alistair in the terminal; it is not run until he says yes:
  rm stats/phys165/codetest30_oct2_1_0.json stats/phys165/codetest100_oct2_1_0.json stats/phys165/items5ab.json stats/phys165/items5ab.txt
  (two 0-byte files from killed tests, and the first items-5ab run, which had the wrong mask; run from z_sq_weighting_wt_lattice47).
Jobs: 12532131 (Part A, 9/9 COMPLETED) and 12533476 (Part B lever 5, COMPLETED). No jobs running or pending for #57.
Core-h: 11.5 + 13.8 = 25.3 of the 50 approved.
Files: summary.txt 15.270-15.274; logs/phys165/*.py; slurm/submit_phys165*.sh; stats/phys165/ (results, records, sha256s).
  Branch phys165 at 27b4c2e, queued, not merged.
SETTLED: the bank's a sin i coverage is physical and complete for He donors up to 10 Msun in every octave; at higher f
  the orbit arm loses to its threshold, not to coverage; no coverage lever buys a measurable population P_det. The alpha
  share is small, and any change would be v2. Checklist #57 is settled.
OPEN: Alistair's yes to the rm above; whether to force-add the stats copies. Nothing else.
