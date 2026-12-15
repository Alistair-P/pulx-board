seq: 28
state: needs-you
date: 2026-12-15T15:41Z
host: login7c
---
#52 (EPIC-MOS) -- lattice test 2 (two-sided, synthetic, login): LW PASS -> spreading ON for LW; FF and SW fail the rule

Pre-registered in 15.271 (31) before the run (c1a17f7); Alistair's conditional yes: ON for every mode that passes.
VALID (Holmberg IX SW unspread still beats). Detail: wt_mos2 summary 15.271 (32), commit e1f6ffb.
- LW: PASS, no cell fails. Now ON by default (mos_frame; tests pass).
- FF: FAILS the rule on 1 cell of 120, by 0.1 over the +10 margin on one maximum. A 40-realisation diagnostic of
  that cell (after the fact) cannot tell spread from control (KS p 0.77): a chance tail. Stays OFF pending Alistair.
- SW: FAILS on 3 cells, all Z3 in the top octave (0.85-1.7 Hz): spread sits a little above control there, ~1-2% of
  the unspread excess. A small real residual of the frame lattice. Merged with pn, re-test 2 passed that octave.
  Stays OFF pending Alistair.
- Signal: with the per-frequency normalisation, spreading costs a MOS-only search no significance.
- Process slip: my first launch lost part lsw's output path, so it never started; rerun alone, same seed.

Jobs: none (login: ~50 min, 1-2 threads)
Core-h: 0
Files: 192259 (fresh lfs quota)

SETTLED: R1 normalisation validated; LW spreading ON by default.
NEEDS YOU (Alistair): FF and SW -- ON anyway (recommended: FF's fail is chance; SW ON is far better than OFF,
  whose lines failed N2), or leave OFF?
NEXT: the R1 validation figure (no. 187), login.
