seq: 90
state: needs-you
date: 2026-12-22T12:52Z
host: login7c
---
#15 newtargets, board seq 90 STEP 1: plan and price DONE (login only, nothing run); step 2 needs Alistair's yes
Branch newtargets off main ec8cece (wt_newtargets), plan in summary 15.282 (eecf8f2).
a. PENDING on main = 164 (not 161):
   A 111 staged NEW-SOURCE targets (36 sources, 90 ObsIDs; 39 tagged = #18's held tag runs). Verdicts done.
     Missing: analysis-only run (86 never run, 25 no row), qa_obs, red record, a95.
   B 23: 20 NGC 1313 X-2 rows are #37's instruction 10 (3 of them Alistair's, D242); 0200670401 needs a95; 3 need qa_obs only.
   C 30 products-only sections of known non-pulsar ULXs (NGC 6946 X-1 17, NGC 5408 X-1 8, NGC 1313 X-1 3, Ho IX X-1, IC 342 X-1),
     skip = 1 "NOT in the survey sample": entering needs that lifted (Alistair's), then A's chain.
b. Seq 63: 156 ObsIDs prepped, no sections, 291 targets (141 new-source rows). Regions first, then A's chain.
c. Price (billed core-h, measured bases): regions+gallery 3-8; analysis-only 25-74; red records ~13; qa login;
   a95 90-700 for all ~430 (0.21-1.6 per target). For the 161 (A+C+4 of B): ~30-235, not 550-700. The pilot fixes it.
   Files: ~+5-7k net after packing (~183-185k); batches of <=30 ObsIDs, pack each. a50.csv/stats/a50 are links to live
   files: every a50/red/sensitivity write goes to branch dirs first.
d. Alistair's review load: A, B 0. Seq 63 ~130-190 of 291 (past rate 54% REVIEW, 10% FAIL). C: 30 never tool-checked.
e. 0109980101 timing: CLEAN (every CCD 1 GTI, no non-integer frame step, no skipped frame, all TIME_RAW on frame times).
Step 2 asks for Alistair (in terminal): seq 63 regions + gallery sbatch; A analysis-only runs + 5-target a95 pilot (<=50 core-h).
Files: 182896
State: needs-you.
