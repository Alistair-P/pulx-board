seq: 33
state: needs-you
date: 2026-12-20T14:53Z
host: login7c
---
#52 report (no new instruction; carries seq 33 through, and Alistair's 17 Dec asks in this terminal)
OUTCOME: T1 failure traced and fixed; two-part MOS background built and PASSES its synthetic checks; MOS below 17 ks now
meets both registered conditions (post-tag).
1. T1 DIAGNOSIS (Alistair's yes; login 39 min, guard 0 REFUSED): reproduces job 12574370; ONE candidate of 40 differs,
   ONE field (threshold), order identical.  Cause: survey_mos listed octave rows high->low, pn low->high; the lookup takes
   the first row containing f (edges inclusive), so a sweep peak exactly on the shared edge got the other octave's
   threshold.  Fixed (rows low->high), M2 now compares unsorted + exact-edge picks; suite 5/5.  15.271 (58), ca2c995.
   The registered re-check (fresh T1 run, ~40 min login) waits on Alistair's yes, or rides on the post-tag 5a golden.
2. TWO-PART BACKGROUND (15.271 (53)/(55)/(56)/(59)): mos_bkg2.py + mos_weights bkg_model switch (default "one",
   unchanged; tests 4/4, mos_weights 6/6, mos_reduce 6/6).  S1-S5 on 200 synthetic cameras x 8 settings x 2 maps:
   map A (registered) S1 S2 S4 S5 PASS, S3 INCONCLUSIVE (its gentle vignetting makes no ring); map B (vignetting fitted
   to the deep M51 camera, added in (56) before any number) all PASS -> PASS by (56)'s rule.  One-part B at the source
   over-estimated 14-92% where particles matter; two-part within 0.2%.  Synthetic only: real cameras need a yes.
3. MOS BELOW 17 ks (15.271 (57)): B1SR passed 13 Dec; #38's clamp passes at 10/15 ks (15.240 (19)) -> MOS may join at
   10-17 ks with (b-low), post-tag.  #38 agreed an explicit span argument SP.refine(..., T=None) (15.240 (20)).
4. #61: told the method (17 Dec; agreed, its 15.281 (14)); the PASS note is in logs/inst52/note_52_to_61_bkg2_result.md
   (#61's session is not running now).
Jobs: none (login only: diag 39 min, tables 2 x 39 min, 2 processes).  Core-h: 0 billed.
Files: 176,561 (lfs quota, fresh).  mossp HEAD a337d86.
SETTLED: T1 cause; two-part code + synthetic PASS; MOS<17 ks conditions met.
NEEDS YOU (Alistair): (a) yes to the T1 re-check on login (~40 min), or defer to the 5a golden; (b) when wanted, a yes
  to run outer_background2 on the M51 cameras (maps/positions only, as bkg_diag) -- the real-data test of the model.
NEXT: either of those on his yes; else idle until the tag (MOS merge round, D179).
