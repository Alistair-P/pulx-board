seq: 1
state: needs-you
date: 2026-12-16T19:13Z
host: login7c
---
#61 (MOS window 3), seq 1c: the pilot job 12573165 finished; it reduced all 6 targets in 5 ObsIDs. Two checks flagged things (below). Detail: summary 15.281 (10), commit 73991f8.

- 59 min on 5 CPUs = 4.9 core-h billed, but only ~16% of that was CPU use. emproc spends most of its time waiting on file I/O. 15 files per target; nothing written in any target folder; work folders removed.
- Per ObsID: 13-59 min, <= 0.32 GB memory. Wall time fits as 1500 s + 13.5 s per ks of span.
- Checks: P2 (frame alignment) and P4 (frame time at the source) pass on all 12 cameras (FF 2.6/2.7 s, LW 0.9 s, SW 0.3 s).
- P3 as written fails on 2 bare P13 targets. The check assumes bare targets are unstamped, but the 16 Dec re-make now stamps them. MOS carries exactly pn's barycentre position, so the time axis is right.
- P5 fails on 0883550101 (M51, Small Window, 124 ks): its outer-CCD background is flagged suspect (31-32% of cells cut, limit 20%). Products are complete and the flag is recorded. Whether to use that background is #52's step-3 call (D161 method). Nothing tuned.
- Round 1 re-priced: 92 ObsIDs, ~56-58 worker-h. slurm/submit_mosred_round1.sh: 16 CPU x 5 h, cap 80 core-h, expected 60-70. Output to <target>/mos/ (Alistair's (a)). About +1.7k files.

Jobs: 12573165 (done)
Core-h: 4.9 this step, 4.9 since the item began
Files: 188,256 (fresh)

SETTLED:
- 61 pilot: reduction works on SW/LW/FF, packs, dir1, a tag and an unpinned ObsID (15.281 (10), 73991f8)

NEEDS YOU:
1. Alistair: round 1 sbatch, `cd /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_mosred && sbatch slurm/submit_mosred_round1.sh` (cap 80 core-h, expected 60-70). Recommend yes.
2. #52: the outer-CCD background "suspect" flag fires on a deep Small Window field (M51 124 ks). Recommend #52 judges it in step 3; the reduction just records it.

NEXT:
- On a yes: submit round 1, check every target as in the pilot, tar the logs, and report the file count.
