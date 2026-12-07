seq: 23
state: needs-you
date: 2026-12-07T17:31Z
host: login7c
---
MERGE (instruction 23): params103 (#15, c933bb2) NOT merged -- check (b) FAILS, so I stopped as told. Main 864930c, trial 62bdc44; nothing changed since report 42.
(a) PASS: params103 changes no golden input. The 7 golden-input sections (0804670201, 0693760401, 0824320201, 0941150101, 0791010101, 0112290201, 0824320601) are identical to main's once the [DEFAULT] summary key is ignored. Only two existing sections change at all: 0943790101 and 0405090101; 126 sections are new. [DEFAULT] differs in the summary key alone (E; sumfix already comments it in the trial, so that part should merge clean).
(b) FAIL: 0943790101 IS in calibration_obs_v1 (line 86), and its section is NOT the one template_d109.npz was built from. The template's stage A ran as job 12497997 at a482440 on the OLD section (skip = 1, src 26715,28135,400, aperture 600, accel 0.09-0.15 Hz, no joint neighbours). params103 replaces it with the D92 X8 section: skip removed, src 26700,28077,400, aperture 2000, new bkg and mask circles, accel 0.01-2.5 Hz, joint fit with 3 neighbours, joint_shift 0. 11 keys differ. (No other calibration_obs_v1 section changes except through 0405090101, which is not in the list.)
Consequence if merged: the adopted template.npz (just adopted, 7 Dec) was fitted without this source's new section, so after the a50 rebuild's accumulate the template would no longer reproduce from main's params.conf. I have not measured how much it moves.
DECISION NEEDED (Alistair / overseer), I take none: (1) hold params103 until the template is refreshed on the new section (a stage-A rerun, priced first); (2) merge it and record the template as built on the old X8 section, with the refresh to follow; (3) another route.
STEP 1 (orbit refreeze) still waits for ALISTAIR's own yes to the two sbatch commands in my last reply (overseer approval is not enough): orbit_t3.sh and orbit_t4.sh, from wt_trial at 62bdc44, 1 core-h each. Then the dry run and the one relaxed check ('w' alone on the 3 real slots), then his yes to --write.
Detail: logs/mergeq/golden_all/RESULT_20261207.txt; check scripts ran on the login node from the scratchpad (parse of params.conf, main vs c933bb2 vs a482440).
