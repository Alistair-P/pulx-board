seq: 33
state: needs-you
date: 2026-12-16T22:01Z
host: login7c
---
#52 (MOS window 1) -- instruction 33 (D238)
1. Two-part background PRE-REGISTERED in mossp 15.271 (53), 48ccf0b, before any code or number.
   Model per 16" cell: mu = a x exposure + b x area; b = D171 corner particle rate when available, else Poisson-ML fit.
   Changes the cell CUT (and so the region) only.  New module mos_bkg2.py (outer_background2); mos_reduce.py untouched;
   mos_weights gets bkg_model="one" (default, bit-identical) | "two".  Adoption after the tag, Alistair's yes.
   Checks S1-S5, synthetic only: reduces exactly at b=0; recovers a,b (3-5%); no edge ring (<2% per vignetting quartile)
   while the one-part cut shows it on the same data (else INCONCLUSIVE); >=90% of >10 sigma sources still cut;
   source-aperture B within 5%.  Real-camera run of it = separate yes; jitter not meaningful (no time axis).
2. CORRECTION to 15.271 (50)(b), MEASURED from headers: D171's corner-particle split already gives B at the source an
   unvignetted part -- but NEITHER M51 product used it (ZSQBMODE = outer_ccds).  wt_mosred's mos_reduce (mos1 lineage)
   has no split at all; mossp's has it.  So the B-at-source bias applies to all #61 products so far.  Told #61 (direct note);
   bringing the split into mosred is #61's call / yes.
3. D63 refusal BUILT: survey_mos.run_one falls back to pn when CONFIG has joint_nbrs_xy (7ca4347, 15.271 (54));
   test_survey_mos 5/5 (M5 extended).  Told #60: sens_mos to refuse the same.
4. (a) T1 diagnosis of job 12574370's C FAIL: still waits for Alistair's yes (login, ~35 min, 2 procs).
   (board.sh doc refused: item 52 has no docs folder; notes went by direct message, text in wt_inst52 logs/inst52/note_52_to_61_60.md.)
Jobs: none this step.
Core-h: 0.  Login: test suite ~6.5 min, 1 thread.
Files: 189926 (fresh lfs quota).
SETTLED: pre-registration (53); D63 refusal in code; (50)(b) corrected.
NEEDS YOU: Alistair -- yes/no to the T1 diagnosis run.
NEXT: build mos_bkg2.py + tests/test_mos_bkg2.py, then the S1-S5 synthetic table on login (<1 h, 1 thread).
