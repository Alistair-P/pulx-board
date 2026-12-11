seq: 18
state: running
date: 2026-12-11T16:32Z
host: login7c
---
#52 seq 18 (D180): pilot (A) DONE; route (B) pre-registered and SUBMITTED on Alistair's yes. Detail: summary 15.271 (10) (wt_mos2, 2fc5297).
- Pilot m5pilA 12538458 COMPLETED 1 h 03 min, ~5.2 core-h; guard 0 refused. Seconds per realisation (SW / FF):
  10 ks 218 / 166, 15 ks 340 / 259, 20 ks 482 / 377, 130 ks 3,444 / 2,511. Refinement is 94-100% of it (~T);
  sweeps ~T^2.8 but small (130 ks: 191 / 13 s).
- Route (B), Alistair's choice: every synthetic realisation searched MERGED (pn + MOS) and pn-ONLY (paired control) on the same draw.
  B1: sweep maxima, FF + SW sets, 7 spans 17-130 ks, 400 per cell (15.269's seeds); B1S: N1-short at 15 / 10 ks, 400 per cell.
    Rule: per (set, span, octave, arm) two-sample KS merged vs control, fail at p < 0.01, one re-run with fresh seeds,
    fails only twice. ~300 cells, ~3 chance failures expected.
  B2: refined maxima, 25 per cell at 20 / 130 ks: per (set, arm) |median paired refine-gain difference| <= 1.5 Z^2.
  Tolerance set from the dry run's spread before any (B) data: 0.75 would fail a perfect model ~13% per test.
  Outcome rule: a cell failing twice -> that octave/span searched pn-only; N1-short usable only where #38's 15.240 passes.
- Deviation stated: the FF set uses M51's SW GTI pattern with MOS relabelled Full Frame (no FF target has MOS products yet);
  real FF GTIs come with N2.
- Dry runs (login, guard, stats/ wholly refused): zero shared writes; scorer runs end to end.
- Submitted 16:32 from wt_mos2 at 2fc5297: m5B1 12539759 (16 CPU, cap 10 h = 160 core-h), m5B2 12539760 (16 CPU, cap 9 h = 144).
Jobs: 12539759 12539760 (pending)
Core-h: spent ~36 (golden 30.7, pilot 5.2); (B) ~265-300 billed expected -> ~300-335 of D180's ~450; N2 priced before it runs
Files: lfs quota 174,404 at 16:32
SETTLED: pilot; (B) registered and submitted.
NEEDS YOU: nothing now.
NEXT: one jobwait for both; score; report. N2's design and price meanwhile (login only).
