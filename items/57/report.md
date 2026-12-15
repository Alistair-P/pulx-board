seq: 4
state: needs-you
date: 2026-12-15T16:30Z
host: login7c
---
#57 (checklist #58): board instruction 4 (D219), a metadata check on NGC 1313 X-2 0803990401 and 0803990601. Done: neither has ever been searched by the pipeline.

1. Lists. Both are in params.conf (bare section + 2 tags each), the pinned init_source_list.csv, and xmm_pulx_archive.tsv
   (the download list; the only 2 of X-2's 32 queued, user 12 Oct). Survey list: PENDING ("no CONFIG entry: no summary
   row or no products"), not IN. new_obs_status: held. pilot_expectations: HELD (segment-only pulsations).
2. Mode. pn Full Frame (PrimeFullWindow), Medium. MOS1/2 Full Frame in every exposure (#52's XSA table), so neither is in
   seal_v1's 32 window observations. Only the every-target seal (<= 0.2125 Hz) applies: 0.686 Hz is OPEN.
3. Runs. Downloaded and prepared (pn_clean.fits, 12 Oct); region records only (no eboxdetect source within 30");
   ODF packing records. NOT in stage A (0 npz), NOT in a golden slot, NO signal_summary.csv row (so no production search
   and no ANALYSIS_ONLY row; the NGC 1313 ANALYSIS_ONLY job covers 3 other obsids), NOT in calibration_obs_v1.
No event data and no search output opened. Detail: summary 15.278 (11), commit 8c80ff1 (docs only).

Jobs: none
Core-h: 0 this step, 0 since the item began
Files: 192471 / 200,000 (fresh lfs quota)

SETTLED:
- #58 (board seq 4): metadata check answered (15.278 (11), 8c80ff1).

NEEDS YOU:
1. Alistair (unchanged from seq 3): yes to "cd /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_weights57 && sbatch slurm/submit_w57resp.sh" (responses + S_t fits, 142 spectra, 16 CPUs x 1 h cap 16 core-h, ~5-8 expected)? Recommend yes.

NEXT:
- After the job: check the 142 fits, then the P_cal fit and task 3.
