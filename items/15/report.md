seq: 30
state: needs-you
date: 2026-12-01T16:14Z
host: login7c
---
#15 (seq 30): NGC 6946 X-1 0200670401 and 0401360301 both PASS and are staged in params.conf; their CONFIG rows need one short prep job (needs Alistair's yes). X8: no eboxdetect source within 60" in 0943790101.
Jobs: 12484646 d63gal4 COMPLETED (1 m 54 s; 3/3). Core-h: ~0.05. Files: +1,250 (3 tars restored, Alistair's yes) + ~50 region products; ~145k/200k.
SETTLED (15.229 (50); d63 755a119)
- Tars restored in place (none pre-existing, tars kept).
- 0200670401 PASS (no flags; net 5911; D63 not selected, nearest source 81" at 0.04x). 0401360301 PASS (flag: high-background flare cut; net 5862; D63 not selected, nearest 73" at 0.04x).
- Staged (d63 params.conf): skip 0, timing 1, analysis_only 1 (no search, D28), name NGC6946-X1, the tool's regions, full band (0401360301's 1.65-1.7 Hz band removed). Preflight on both: 0 errors.
- X8 in 0943790101 (report only): REVIEW (re-centred 2.0"; diffuse +226%); nothing within 60" (nearest 65" at 0.13x), none vetoed. Same picture as 0110900201.
NEEDS YOU (Alistair)
- yes to: cd /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_d63 ; sbatch slurm/submit_d88prep.sh
  cosma5, 1 CPU, 6000M, 1 h (cap 1 billed core-h). preprocess -a -f for the 2 ObsIDs: redoes the analysis with the new regions (OVERWRITES dir/ products; backed up to archive/d88_pre_20261201/, sha256-checked), writes one ANALYSIS_ONLY row each to the production signal_summary.csv; no search. Out/err: stats/new_obs_regions_d63c/d88prep_<jobid>.out/.err. Stop: scancel <jobid>.
NEXT
- After the prep: confirm both appear IN/PENDING in survey_list (and what the a-cut needs for them); then the KNOWN_PAIRS answer and the queue go-ahead.
