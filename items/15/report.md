seq: 33
state: needs-you
date: 2026-12-01T22:44Z
host: login7c
---
#15 (seq 33): D98 written and recorded; gallery plot v2 built on branch galv2 with 3 examples; full redraw priced, awaits Alistair's yes. SUPERSEDED.txt written.
Jobs: none. Core-h: 0 (login minutes). Files: +4 (examples, SUPERSEDED.txt).
SETTLED (15.229 (53)-(54); d63 cbbea48, queue entry updated; galv2 a240532)
- D98: REVIEW_VERDICTS.txt -- X8 0943790101 yes, 0110900201 no; check 0 problems. Recovery set = NGC 2403 ULX 0164560901 + X8 0943790101 (recorded). 0943790101's X8 section waits for the one params.conf update with his other answers (D96).
- Test leak found and fixed: the full suite had rewritten two committed staging files (test_region_review: STAGE_TARGETS; test_targets18: VHELD, REVIEW_FILE). Restored from git; the four staging suites pass and leave data/ byte-identical. d63's queue entry now names HEAD cbbea48 (bf8578b + 3 commits: summary + this test fix) -- the trial merge 8861261 needs them.
- D94 v2 (logs/d63/review_v2.py, rendering only): zoom with p contours (0.5/0.1, 1.5 keV) and D63 dominance shading; QA exposure map + D77 fraction; radial profile with ELLBETA x fitted S + background, D76 split, neighbours; spectra 0.2-12 keV with g(E)^0.75; K(r); numbers box. Text wrapped. Examples (4-20 s each): stats/region_review_gallery_d63/v2_examples/v2_0405090101.png (NGC 1313 X-2, bright), v2_0670950101.png (NGC 891, D63-selected), v2_0870930101.png (Holmberg IX X-1, Small Window). Unprepped intake targets have no pipeline p: (a) without contours, (e) "p not available".
- SUPERSEDED.txt in stats/region_review_gallery/ -> stats/region_review_gallery_d63/.
NEEDS YOU (Alistair)
- yes to: cd /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_galv2 ; sbatch slurm/submit_galv2.sh (cosma5, 1 CPU, 6000M, 2 h cap; expected 0.4-0.8 billed core-h). ~150 targets -> review_v2.png per target, links in stats/region_review_gallery_d63/v2/. Out/err: stats/new_obs_regions_d63c/galv2_<jobid>.out/.err. Stop: scancel <jobid>.
- REVIEW_VERDICTS.txt: 26 lines still blank.
NEXT
- On yes: the full v2 redraw; queue galv2 when Alistair is happy with it.
