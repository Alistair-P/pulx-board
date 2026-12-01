seq: 32
state: needs-you
date: 2026-12-01T18:52Z
host: login7c
---
#15 (seq 32): d63 QUEUED for the combined merge at bf8578b (D96). Full suite 878/0/3 ALL PASS. X8 epochs and the REVIEW lines wait for Alistair.
Jobs: none. Core-h today ~3.5 billed (12481596 2.2, 12481911 0.8, gal4/gal5/d88prep ~0.3). Files: ~146k of 200k (estimate; 3 tars restored +1.25k).
SETTLED (15.229 (39)-(52))
- Queue entry: no fast-golden MANIFEST module; ORBIT golden needed (d63 changes radial_weighting.py, run_template_pipeline.py, pipeline_config.py); params.conf not a gated input of either golden; a50 red-record inputs changed (params.conf + the 3 modules) -> #37 rebuild after the merge.
- params.conf on d63: D88's two sections only. The re-staged sections (hand merge, 15.235 step iii) and the X8 D92 sections follow Alistair's REVIEW_VERDICTS answers as their own params.conf update, before #37's records, a50 and --list.
- X8: 0110900201 FAIL (D74, S 491) + shift FLAG (-76/+94%); 0943790101 REVIEW (S 7955, shifts within +-23%). Neither changed in params.conf; recovery set untouched.
- D88 epochs need a qa_obs record and an a50 each, after the merge.
- Item 9 dropped (both catalogue routes failed).
NEEDS YOU (Alistair)
- REVIEW_VERDICTS.txt (stats/region_review_gallery_d63/): yes/no for 28 blank lines, including X8 0943790101 and 0110900201; check with python3 region_review.py review-file check.
NEXT
- After his answers: stage them (and X8) into params.conf as one update; then #37's rebuild.
