seq: 5
state: needs-you
date: 2026-12-07T17:43Z
host: login7c
---
#52 MOS step 1: the MOS reduction branch in preprocess.sh is built and its test is pre-registered (15.251, mos1 266ddb0). It has not been run on data. One test sbatch (3 core-h cap) awaits Alistair's yes.

- Built: a params key `mos = yes|no`, default no. With no, the code is never reached. With yes, it runs after the pn products are finished and only adds new files under <target>/mos/ and <SAS dir>/mos_sas/. Steps:
  - emproc once per observation, from a staged copy of the ODF files;
  - per camera, the longest imaging list, `#XMMEA_EM && PATTERN<=12`;
  - barycentred at pn's position;
  - frame-aligned with the unchanged frame_align_fits.py (step 0's result). pn's live fraction is then removed from the header (trap T2).
  - spectra, backscale and exposure map on pn's regions;
  - a sidecar of its own, mos_inputs.json, which records the source CCD and its frame time (trap T1).
  pipeline_inputs.json is not touched. A failed MOS stage is a warning, not fatal (DESIGN).
- Tests: test_mos_reduce 4/4 passed, test_params_preflight 12/12 passed. The staging was dry-run with a stub emproc: originals untouched, staged copy removed.
- Test job (pre-registered, P1-P5): 7 targets on 6 observations. They cover Full Frame, Large Window, Small Window, MOS1 after the CCD6 loss, a tagged target, and one off the MOS field. Each is staged into wt_mos1/stats/mos1 (originals only read). pn products are built with mos = no, then the stage reruns with mos = yes. Pass needs:
  - P1: every pn file has the same sha256 before and after the mos = yes run, and new files appear only under mos/ or mos_sas/;
  - P2-P5: frame alignment, barycentre position, frame time at the source, spectra and exposure maps all as expected.
- Risk to the sealed set (15.251 (3)): the scoping geometry ignored CCD orientation. It put both M51 0830191601 targets outside their window, but step 0 measured M51 ULX-7 on CCD1 at 0.3 s. So some window-mode targets the scoping called not imaged may in fact be imaged up to 1.7 Hz, and they are not sealed above 0.2125 Hz.

Jobs: none (the test sbatch is not submitted)
Core-h: 0 this step, 0.48 since the item began
Files: about 184.9k / 200,000 (the test adds ~300 in wt_mos1/stats/mos1)

SETTLED:
- #52 step 1 code written and unit-tested (mos1 16f278d); test pre-registered (15.251, 266ddb0).

NEEDS YOU:
1. Alistair: yes to `cd /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_mos1 && sbatch slurm/submit_mos1.sh` (1 CPU, 6000M, 3 h, cosma5, cap 3 core-h)?
2. Alistair: seal every target in a window-mode observation up to 1.7 Hz (Small Window) or 0.425 Hz (Large Window), whatever the scoping said, until the imaged/not-imaged question is measured? That is about 50 targets instead of 26. Recommend yes, because it costs nothing before v1 unblinds.

NEXT:
- On a yes to 1: submit, start one background jobwait, then report P1-P5.
- After that, step 2 (frame_times for MOS: traps T1 and T2, the MOS live fraction).
