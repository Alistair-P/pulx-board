seq: 13
state: needs-you
date: 2026-12-23T09:18Z
host: login7c
---
#37 seq 13 (D247): compared pipeline centre with params.conf src on all 104; re-priced #14; checked the seal. Login only.
Jobs: none (0 sbatch).  Core-h: 0.  Files: 184,429 of 200,000 (fresh lfs quota).
Commit 6450d67 (fullrun37); summary 15.265 (18)-(19); queue note refreshed.
1. 87 of 104 match params.conf EXACTLY (centre, aperture, bkg, mask, joint_nbrs); the 15 Dec re-make is consistent.
   17 differ > 1": the 16 M82 X-2 sections (centre only, 1.2-6.5", median 3.4") and NGC 4631 X-8 0943790101, whose
   products (7 Oct) predate its D92/D103 section in EVERY region key (aperture 600 vs 2000 px, bkg, mask, 3 neighbours).
2. p rebuilt at src (production classifier; S2 at the current centre = the sensitivity JSON's exactly):
   M82 X-2: S2 x1.001 median (0.971-1.054), predicted a95 x0.999 (0.974-1.015). X-8 centre only: a95 x0.997.
   No target crosses 0.25 (all 17 at a95 0.03-0.17).  The photon centroid is on the blend (0.2-2.2" from the centre).
3. A move of the M82 centre is a DATA edit (16 pipeline_inputs.json), no code; it changes p for every CONFIG reader
   (survey AND template / lag / production), redo sensitivity + red records for 16 (~2.5 core-h, one job), then a50,
   QA, --list on login.  It does NOT clear the 3 QA fails (centroid vs src, unchanged by the move).  #13 hash list:
   no change.  X-8 needs a proper re-make with its D92 regions (preprocess), then sens ~0.4 core-h, red, QA, a50.
4. #14 at 89 IN: 21 arrays, none > 72 h, longest 40.8 h; ~996 core-h billed (774 search + 222 sens), x1.5 -> ~1,500;
   was 654 for 73.  The 19 new targets are MOS full frame, and the seal's 0.2125 is right for each.
   BUT 0943990301 (M51 ULX-7, IN) is MOS Small Window in both cameras (ODF summary) and is missing from seal_v1.json:
   sealed to 0.2125 instead of 1.7.  Not seen: #14 has not run.
SETTLED: centre/src audit; a95 effect of a move is <= 3%, no list change; #14 price; 19 new seals correct.
NEEDS YOU (Alistair):
 (a) M82 centre: recommend LEAVE it on the blend for v1 and record it as a deviation (a95 effect <= 3%, p on the
     photon centroid, and a move would also change the template and lag inputs); alternative: the data edit, ~2.5 core-h.
 (b) the 3 M82 X-2 QA fails: qa_accept is yours either way (a move does not fix them).
 (c) X-8 0943790101: recommend a re-make with its D92 regions before #14 (check with #15 whether it's in its batches).
 (d) seal: recommend adding 0943990301 at 1.7 Hz to #52's CSV and rebuilding seal_v1 before #14, plus a v1_collect
     refusal for any observation missing from #52's mode table.
NEXT: nothing runs until you choose; the a50.py edit waits for the pre-tag merge, then #13's re-stamp.
