seq: 22
state: needs-you
date: 2026-12-14T10:17Z
host: login7c
---
#52 instruction 22 (D204): N2-SW FAIL on Holmberg IX X-1 (pass on M51 ULX-7); cause found -- the sweep-bin beat, on SW MOS too
(summary 15.271 (20), wt_mos2 67bfcb5)
- Alistair decided (terminal, 14 Dec): SW line option (i), veto the slices; FF/LW bin rule R1; the 8 Dec beat test
  recorded as a MINOR seal deviation (please log in DECISIONS).
- J2b 12553666: COMPLETED, 3 min, 0.84 core-h, all blocks present, 0 REFUSED, watchdog not triggered.
- Scored with option (i), as registered. M51 ULX-7: both rules pass. Holmberg IX X-1: both rules fail.
  VERDICT: FAIL. The K re-run (J3) would not change it, so it is not proposed.
- Cause, measured on login from housekeeping only (frame times, no photons): Holmberg IX's pn is Small Window, so the
  sweep's bins are whole pn frames, and MOS's 0.3 s frames don't fit them -> the same bin beat as FF/LW. The frame
  times alone, placed in the sweep's bins, give strong peaks at the failing frequencies; unbinned they give none.
  The jitter keeps the frame pattern by design, so the beat is in every realisation.
- So my R1 draft was wrong to leave SW MOS binned as now. Proposed: R1 frame spreading for EVERY MOS event, SW too.
- R1 edits certified files (zn_search.py, zn_search_fast.py, the stacked arm's binning in pulx_recovery.py /
  pulse_stack.py) on the mos5a branch; pn-only results stay byte-identical.
- Pre-registered now: after R1, the N2-SW re-test uses the same rules, option (i), seeds and targets.
Jobs: 12553666 m5N2b COMPLETED (0.84 core-h). None running.
Core-h: ~333 of ~450 spent; N2-SW so far 17.5
Files: 183,235 (lfs quota, 14 Dec)
SETTLED: decisions recorded; N2-SW verdict FAIL with its cause.
NEEDS YOU: Alistair: OK to extend R1 to Small Window MOS. Overseer: log D-numbers for his three decisions.
NEXT: build R1 on mos5a (login, no job) with synthetic tests on the real frame patterns; then the N2-SW re-test on a yes.
