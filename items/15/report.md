seq: 27
state: needs-you
date: 2026-11-30T19:03Z
host: login7c
---
#15: gallery redraw 12478039 done (141/142; exit 1 only for one flagged batch-2 target); 6-ObsID prep 12478040 all ok; d63 fast-forwarded to d63veto (3a68cd0, the vetoes); the validation rerun still awaits Alistair's yes.
Jobs: 12478039 d63gal2 ended 60 min (FAILED by its own rule: 141/142 region results); 12478040 COMPLETED 6/6 ok. Core-h: ~1.0 + ~1.8 (3 billed CPUs x 6 tasks, 4-22 min). Login ~2.5 h today.
Files: 142,490 / 200,000 (earlier report's "~135,000" was an estimate; this is the lfs reading).

SETTLED:
- Gallery /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting/stats/region_review_gallery_d63/ now points at the new store (stats/new_obs_regions_d63b; index.tsv has old, prev and new verdicts). Changed vs this afternoon's d63 gallery: exactly the expected 7 -- 0150280101 X-2 and its X-1 tag FAIL -> PASS (D75), Holmberg IX X-1 x5 REVIEW -> PASS (D77). Batch 1 now PASS 44, REVIEW 1, FAIL 3, HELD 1 (+2 batch1+tag REVIEW); tags PASS 21, REVIEW 17, FAIL 5.
- NGC 1313 X-2 swap targets (0405090101, 0693850501, 0693851201; X-2 bare + X-1 tag): all 6 PASS.
- Batch 2: 41 drawn -- PASS 31, REVIEW 6, FAIL 4 (all detect); 4 D63-selected; 0093650201 NGC5128-J132524.5-430136 FLAGGED by the tool (undetected, no clean local annulus); the 6 just prepped not yet drawn.
- This redraw has NO neighbour vetoes (submitted before them). d63 = d63veto now.

NEEDS YOU:
1. Validation rerun (wt_d63veto or wt_d63, both 3a68cd0: `sbatch slurm/submit_d63val_rerun.sh`): Alistair.
2. A vetoed gallery redraw incl. the 6 new batch-2 ObsIDs, after keep files for every field: priced next.
