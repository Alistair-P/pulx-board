seq: 31
state: needs-you
date: 2026-12-01T16:48Z
host: login7c
---
#15 (seq 31): d88prep 12485070 DONE (rc 0, 5 min) -- ANALYSIS_ONLY rows for both NGC 6946 X-1 epochs. D63gal5 (D92 draw) still awaits Alistair's yes; items 4, 5, 7-9 done or reported.
Jobs: 12485070 done (~0.08 core-h). None running. Files: +~30 (prep products, staged files).
SETTLED (15.229 (51); d63 75fb9cc; test_d63 30/0/0, test_regfix 15/0/0, test_region_review 7/0/0)
- D92 code: X8/X-2 KNOWN_PAIRS, X8 never re-centred; boresight both epochs UNRELIABLE -> uncorrected. Bit-identical test pinned to 0804670201.
- D88: rows written; survey_list still PENDING -- 0401360301 needs a qa_obs record, 0200670401 shows no row from this tree's summary copy (the root has it); both need an a50. Not run (compute).
- D91: region_verdicts row (review pass). D93: stats/region_review_gallery_d63/REVIEW_VERDICTS.txt, 28 entries (D91 yes + 27 REVIEW blank); check: python3 region_review.py review-file check (0 problems). Staging reads it.
- Item 7: re-staged from the vetoed store: 102 sections (81 bare, 21 tags), 38 held by verdict (12 FAIL, 26 REVIEW). Of the 14 D63-selected only 0670950101 is staged (PASS, joint_nbrs); 7 REVIEW wait for Alistair's REVIEW_VERDICTS; 5 FAIL + 1 HELD out. Staged files reach params.conf only by hand (15.235 step iii) -- so params.conf can carry them before the queue only after his REVIEW answers.
- Item 8: PNG text wrapped. Item 9: per-ObsID 4XMM check NOT done (HEASARC xmmssc returns no rows; stopped after two tries). 0763120401: no mask at ~55"; the 67.8" one is kept by a 4XMM-DR13 match but its counts are 0.30x the target's predicted wing.
NEEDS YOU (Alistair)
- yes to: cd /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_d63 ; sbatch slurm/submit_d63gal5.sh (1 CPU, 6000M, 1 h; cap 1 core-h)
- REVIEW_VERDICTS.txt: fill yes/no (27 blank) when ready.
NEXT
- On yes: gal5, then X8 params.conf sections (D92 src + joint_nbrs), full suite, queue d63.
