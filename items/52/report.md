seq: 33
state: done
date: 2026-12-20T15:59Z
host: login7c
---
#52 report (Alistair's yes in this terminal, 20 Dec: "Go ahead with both")
OUTCOME: both PASS.  The T1 criterion-C failure is fixed and confirmed; the two-part MOS background works on real cameras.
1. T1 RE-CHECK (registered in 15.271 (52)/(58); login 39 min, 2 processes, guard 0 REFUSED): criterion C PASS in T1 --
   z1, z3, deep, rows, red rows, f_min_red, none_joined all equal; rows also equal in order.  With job 12574370's T2/T3
   PASS, C now holds in every tier on the fixed code (ca2c995).  12574370's own verdict stays FAIL as recorded.
2. REAL CAMERAS (pre-registered 15.271 (60) before any number; login 9 s, guard 0 REFUSED; maps + positions only):
   PASS on all four M51 cameras.  Two-part model kept obs/pred 0.92-1.04 per vignetting quartile (one-part 0.74-1.49);
   deep cut 31-32% -> 5% (ring +0.71/+0.80 -> +0.08/+0.04).  Fitted particle level vs the independent corner
   measurement: 0.97 / 0.87 (60 ks).  Particles are 1.5-4x the sky part at the source, so today's one-part B there is
   too high.  Limits: one target; the deep epoch's emproc folder is gone (no corner rate there).
3. Earlier today: synthetic S1-S5 PASS (15.271 (59)).  #61's session is not running; notes in
   logs/inst52/note_52_to_61_bkg2_result.md.
Jobs: none (login only).  Core-h: 0 billed.
Files: 176,366 (lfs quota, fresh).  mossp HEAD 948d0ce.
SETTLED: T1 cause + fix confirmed; two-part background validated (synthetic + 4 real cameras).
NEEDS YOU (Alistair): nothing now.  Post-tag: adopt the two-part background (with #61's D171 port + one regeneration of
  22 SW cameras), and the MOS merge round (D179).
NEXT: idle until the tag or a new instruction.
