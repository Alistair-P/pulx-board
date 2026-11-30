seq: 21
state: running
date: 2026-11-30T14:48Z
host: login7c
---
#15 seq 21 (D72/D74), batch-1 interim: batch 1 redrawn with d63's tool (job 12476071, Alistair's yes; 51/51 drawn, 4 selected, 23 min); 5 verdicts changed, all Holmberg IX X-1 FAIL -> REVIEW under D63 (2), as the stage-1 report predicted. Tags still running.
Jobs: 12476071 d63gal (cosma5, 1 CPU, 6000M, 5 h cap; running). Core-h: <= 5 billed for it; login ~45 min one thread.
Files: ~126,200 / 200,000.

SETTLED:
- Gallery: /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting/stats/region_review_gallery_d63/ (index.tsv: old/new verdict, changed, selection, fitted counts, the count gate). Current gallery, region records, params.conf only read. d63 43d2ade (D74 in; suite 862/0/3).
- Batch 1 verdicts, old -> new: PASS 38 -> 38, REVIEW 3 -> 8, FAIL 9 -> 4, HELD 1 -> 1.
- Changed (5): 0870930101, 0870930301, 0870930401, 0870930501, 0870931001 HolmbergIX-X1: FAIL (fov) -> REVIEW (aperture<90%). D63 (2): fov tests background circles only; the aperture's exposed fraction < 0.90 is a REVIEW flag and corrects the count. All counts pass (net 46,614-78,189). 0111800101 also gains aperture<90% but stays PASS (Alistair accepted its REVIEW flags, D61).
- Selected (4), fitted target S under D74: 0670950101 64,857 (PASS, unchanged); 0884030101 39,945 (REVIEW, unchanged); 0674210601 3,890 vs aperture net 30,716 (FAIL on detect, unchanged); 0400560301 2,749 (HELD under D60, unchanged; its detect check fails). All fits converged.
- Remaining FAILs unchanged: 0150280101 X-2 (detect), 0504780101 (counts, net -1,103), 0830191401 M51ULX7 (counts, net 929), 0674210601 (detect).
- Alistair's OK (this terminal): deleted the 4 test folders ODFs/0884030101/targets/d63g_*, d63t2_* (1.3 GB, 54 files) and the stray untracked data/d63_validation.conf (d63 tree).

NEEDS YOU:
1. Pilot sbatch: Alistair said "yes to the validation plots"; I asked him to confirm the exact command before submitting.

NEXT:
- Tags part (43): report when indexed.
