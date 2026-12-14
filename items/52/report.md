seq: 24
state: needs-you
date: 2026-12-14T13:01Z
host: login7c
---
#52 seq 24 (D206): R1 built per mode; synthetic lattice test PASSES in FF, LW and SW; N2-SW re-test pre-registered and priced, NOT submitted.
- Built on mos5a (wt_mos2 9ccc0c3, login only): sweep frame spreading, one switch per MOS mode (FF/LW/SW), ALL OFF by default.
  pn is never spread; spread=None is the old code path (zero widths give bit-identical Z^2, tested), so pn-only and golden 5a are unchanged.
  Edited certified files zn_search.py, zn_search_fast.py, pulx_recovery.py (golden after the tag, D179). pulse_stack.py needed no change.
  Option (i)'s SW vetoes are still applied in the scorer.
- Tests: new test_frame_spread 5/5; zn_search 45/45, mos_combine, mos_frame, comb_parts, n2, sweep_dt all pass.
- Lattice test (criteria committed before the run): synthetic photons on the real MOS frame centres of 5 obs x 2 cameras, 200k photons each, R = 6.
  Unspread: the beat shows in FF 108/120, LW 19/25, SW 50/80 cells (Z up to ~7000 / ~930 / ~3060). Spread: 0 failing cells in every mode.
  Worst spread-minus-control +3.8 (limit +10). Test valid (beat seen on Holmberg IX SW).
- Cost of R1, to know: MOS's share of the SWEEP's power drops by sinc^2(f lf D) exactly as predicted:
  ~0.59 at an FF octave top (0.15 Hz), ~0.66 at 1.2 Hz on SW. Exact refinement unaffected. Matters for B tests / a50, not for nulls.
- Correction: M51's frame pattern beats too; it passed N2 because of its low counts, not because its pn is Full Frame (15.271 (20)(d) guessed wrong).
- Re-test pre-registered (15.271 (22)(c)): rules K and L unchanged, option (i), same two targets, r 0-49, FRESH seeds (TAGSET n2r1),
  ZSQW_MOS_SPREAD=SW, new folder logs/mos5/n2r1/. This replaces (20)(e)'s "same seeds", changed before any re-test exists.
- Price: slurm/submit_mos5_N2r1.sh (m5R1s), 16 CPUs, 90G, 45 min: ~3-5 core-h expected, cap 12.
- Owed: a validation figure for the lattice test, to be made with the re-test.
Jobs: none. Core-h: 0 (login: 2950 s + 552 s probe, 1 thread).
Files: 185,095 / 200,000 (lfs quota, fresh).
Detail: summary.txt 15.271 (22) (wt_mos2 31ea2ad); logs/mos5/r1/lattice_R6.{json,log}.
SETTLED: R1 built and switchable per mode; the lattice test passes in every mode.
NEEDS YOU: Alistair: does R1 cover Small Window MOS (recommended: yes)? Then a yes to "sbatch slurm/submit_mos5_N2r1.sh" from wt_mos2.
  Also: should FF/LW spreading be the default now (it changes golden 5a's merged numbers), or stay off until the post-tag golden round?
NEXT: on both answers, submit the re-test and score it; then B3 and N2-FF/LW.
