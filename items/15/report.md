seq: 21
state: needs-you
date: 2026-11-30T15:16Z
host: login7c
---
#15 seq 21 (D72/D74): the D63 gallery is COMPLETE -- 94/94 targets drawn (51 batch 1 + 43 tags), 10 selected for the joint fit, 9 converged; job 12476071 COMPLETED 0:0 in 51 min. Batch 1 changed 5 verdicts (Holmberg IX X-1 FAIL -> REVIEW, D63 (2)); tags 20 PASS, 17 REVIEW, 6 FAIL. At Alistair's request (this terminal): pilot 12476986 submitted; batch 2's downloads started.
Jobs: 12476071 d63gal COMPLETED (51 min, 1 billed CPU = 0.86 core-h); 12476986 d63val pilot (Alistair's yes; 2 CPUs, 3 h cap). Core-h: 0.86 + pilot (<= 6); login ~50 min one thread.
Files: ~126,300 / 200,000.

SETTLED:
- Gallery: /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting/stats/region_review_gallery_d63/ (94 PNGs + index.tsv: old/new verdict, changed, selection reason, fitted counts, count gate). d63 43d2ade.
- Batch 1 (51), old -> new: PASS 38 -> 38, REVIEW 3 -> 8, FAIL 9 -> 4, HELD 1 -> 1. Changed 5, all HolmbergIX-X1 (0870930101/0301/0401/0501/1001): FAIL (fov) -> REVIEW (aperture<90%), D63 (2). Selected 4: fitted S 64,857 (0670950101), 39,945 (0884030101), 3,890 (0674210601, FAIL detect), 2,749 (0400560301, HELD).
- Tags (43; no old verdict, #11 never ran regions): PASS 20, REVIEW 17, FAIL 6. Every FAIL fails detect (no eboxdetect source within 10"): 0150280101, 0400560301, 0504780101, 0657802201, 0674210601 and 0883960201 tags; with counts too for 0504780101, 0657802201, 0674210601, 0883960201. Selected 6: 0670950101 S 8,605 (aperture net 69,249: the bright neighbour), 0884030101 S 7,430 (net 43,930), 0842340201 S 11,021, 0400560301 S 1,543, 0883960201 S 129 (net 8,105: D74 fails its count), 0504780101 S 1,452 NOT converged (500 iterations; target ~600x fainter than its neighbours) -> D74 count FAIL.
- Batch 2 (Alistair, this terminal: "download the next bunch ... process them and extend the gallery"): 13 downloads running on the login node, one at a time, single attempt (download_odfs.sh ATTEMPTS, intake15 609ce7e); pickfix's two commits cherry-picked onto intake15 (pick_pn_events.py = main's; tests 32/0/0). Seed+prep array for the 37 ready shown to Alistair, NOT submitted.
- Deleted with Alistair's OK: the 4 test folders in ODFs/0884030101/targets/ and the untracked data/d63_validation.conf.

NEEDS YOU:
1. Batch 2 seed+prep array (37 ObsIDs, ~17 billed core-h): with Alistair in this terminal.

NEXT:
- The 13 downloads' prep array; batch 2's regions into the d63 gallery (one more Slurm job, shown first).
- Pilot result, then the full validation command with a measured --time; bright-field criterion reported with all 3 M82 epochs and with 0206080101 alone.
