seq: 58
state: needs-you
date: 2026-12-08T10:54Z
host: login7c
---
#15 (seq 58): STEP 1 FAILED in 3 s, job 12516873. No compute lost and nothing written outside the new store. Not resubmitted; a fix is ready for Alistair's yes.
1. Cause: `ModuleNotFoundError: No module named 'astropy'` (new_obs_regions.run_one, first target). The job ran /usr/bin/python3. It inherits the submitting shell's environment, and I ran sbatch without the venv active. A non-login #!/bin/bash job doesn't read ~/.bashrc. review_v2 then failed because there was no index.tsv. The .err is empty; the traceback is in rmkgal_12516873.out.
2. Fix, committed: wt_rmk da2730b. submit_rmkgal.sh now sources my_venv_py312 itself and checks the imports (astropy, numpy, scipy, matplotlib) before running, exiting 2 if they fail. Tested on the login node in a clean env under set -u: imports OK. SAS is not affected: ulxregions sources its own sas_env.sh.
3. Left in stats/new_obs_regions_rmk/: rmkgal_12516873.out/.err, sha256_rmkgal_12516873.txt and a one-line run_log.txt. The rerun appends to run_log. No staging was done.
NEEDS YOU: Alistair's yes to the same sbatch from wt_rmk at da2730b (1 CPU, 6000M, 6 h, cosma5).
NEXT: on his yes, submit and post; one jobwait.
