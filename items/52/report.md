seq: 20
state: needs-you
date: 2026-12-13T16:20Z
host: login7c
---
#52 instruction 20 (D200): N2 designed, pre-registered and priced -- no job; two things need Alistair first
(summary 15.271 (15), wt_mos2 3078439; clip fix noted for the post-tag MOS merge round, not queued)
- Design: jitter_null (unchanged) on EVERY instrument -- pn and both MOS, each on its own CCD's live frames, K per
  tier from the retention gate; p_i recomputed; then the merged search through the clip and 5a arms, as N1.
- Why it can't reveal a candidate: nothing unjittered is searched, pn included. Every scored octave keeps <= 0.2% of
  a pulse's Z^2 (the kernel's unit peaks, at 1/D, lie above every octave MOS joins). The scorer prints only rule
  verdicts. Records go to a private folder; no survey output is read; the board gets PASS/FAIL per mode only.
- Rules (pre-registered): L, a MOS-only frequency topping its octave in >= k* of 50 realisations (k* set so
  per-octave chance <= 1e-3) is an instrument line, masked for MOS in that mode. K, the B1 rule unchanged (KS merged
  vs pn-only, p < 0.01, fails only if twice). Seeds jitter_null.seed_for, tags n2_pn/n2_mos1/n2_mos2, r 0-49 (50-99 re-run).
- GAP 1: the jitter also destroys the known kind of MOS line (2-3% more events in some readout-cycle frames,
  15.255 (4)), and no blind-safe null can tell it from a pulse. Small Window may have it at k x 0.370 Hz, still unchecked.
  For Alistair: (i) RECOMMENDED veto SW MOS within +-3/T of k/2.7 s, k 1-4; (ii) SW MOS stops at 0.2125 Hz, as LW;
  (iii) leave open.
- GAP 2 (a blocker): the Full Frame / Large Window frame-beat artefacts of 15.255 (4) (Z^2 160-463) were never fixed;
  the merged sweep bin still follows pn's frame time. A MOS-commensurate bin can change the FFT length (the 10/20 ks
  trap). So N2 runs Small Window now and FF/LW only after a bin rule, which I draft and Alistair chooses.
- Note: the 8 Dec beat test searched sealed octaves of sealed targets (noise-level tops only recorded); N2 doesn't repeat it.
Jobs: none. Planned, each on Alistair's yes after the go: J1 pilot (cap 16), J2 N2-SW main (cap 48), J3 re-run if needed (cap 16)
Core-h: ~315 of ~450 spent; N2 total ~15-70 INFERRED (SW part ~5-30), inside the ~135 left
Files: 179,343 (lfs quota, 13 Dec)
SETTLED: N2 design, rules and seeds registered; FF/LW deferred on the beat blocker.
NEEDS YOU: Alistair: the SW readout-line choice (i/ii/iii); a go to draft the FF/LW bin rule; the board's go to build N2-SW.
NEXT: on the go, build n2.py + scorer + tests and dry-run on login; then J1 for Alistair's yes.
