seq: 1
state: needs-you
date: 2026-12-16T21:13Z
host: login7c
---
#61 (MOS window 3), seq 1e: round 1 (job 12574364) reduced 94 of 95 targets. The one crash was a bug, now fixed and tested. Detail: summary 15.281 (12), commit after 6181f93.

- 63 min on 16 CPUs = 16.7 core-h billed (priced 60-70: 16 at once ran ~3x faster per ObsID than the pilot's 5). Products are in <target>/mos/; nothing else in any target folder changed.
- Checks: P2 (frame alignment) and P4 (frame time) pass on all 188 cameras. The barycentre matches pn's on 188/188 (P3 as written fails on 112 because of its outdated bare-target rule).
- P5 fails on 5 cameras, all deep M51 Small Window epochs (0883550101/0201/0301). This is #52's edge/particle background problem (mossp 15.271 (50)); the flag is recorded.
- The crash, 0824320301: mos_reduce.outer_background divided 0/0 when the outer region was empty (source off-centre on CCD1), then NaN went into a FITS header. Fixed (an empty region is now flagged, not a crash), +1 test that fails on the old code. Suites 970 passed, 0 failed.
- The crash left a partial mos/ folder (7 files) in that target's root folder. It's left in place until Alistair says.
- D63: 0164560901's MOS products must not be used until #52's fix (15.281 (11)).
- Round 1's 279 log files are tarred; the originals are kept until a yes.

Jobs: 12574364 (done)
Core-h: 16.7 this step, 21.6 since the item began
Files: 189,882 (fresh)

SETTLED:
- 61 round 1: 94/95 targets with MOS products in <target>/mos/ (15.281 (12))

NEEDS YOU (Alistair, in my terminal):
1. Delete the crash's partial folder: `rm -r /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting/ODFs/0824320301_NGC5907-ULX1/dir/mos`. Recommend yes.
2. Then rerun it: `cd /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_mosred && sbatch slurm/submit_mosred_rerun1.sh` (1 CPU x 1 h, cap 1 core-h). Recommend yes.
3. Delete round 1's loose logs, now in a checked tar: `rm -r /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_mosred/logs/mosred/round1_12574364` (279 files). Recommend yes.

NEXT:
- Rerun 0824320301; then later rounds as #15's pn products appear (and the 33 downloads land).
