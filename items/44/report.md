seq: 35
state: done
date: 2026-12-10T20:14Z
host: login7c
---
D165 Part B done (report only, synthetic; summary 15.274). Inside the bank, short orbits at 0.425-1.7 Hz cost what the
octave's higher thresholds predict, plus ~4%. No coverage lever buys a measurable population gain.
- Lever 5, measured (job 12533476): the physical-units model is CONFIRMED in both octaves (union median |dlog10
  lam50| 0.016-0.030 vs the 0.04 limit). Part A's "scales past the limit" is withdrawn. Cell union lam50: 0.425-0.85 Hz
  61-92 (30 ks) / 108-251 (100 ks); 0.85-1.7 Hz 83-93 (30 ks). Outliers: 0.05 d He edge at 100 ks (+0.16 dex) and
  0.63 d at 30 ks (+0.10-0.12 dex).
- Rule c FLAG: at 100 ks the measured orbit noise v20 is 2.87 above the shifted base (limit 1.0); at 30 ks it matches
  (-0.10). So the one 0.85-1.7 Hz 100 ks entry (c7, lam50 128) is probably optimistic. The four 30 ks entries stand.
- Item 5: (a) period limit to 3.41 d: gain 0, because the existing arms already win there. (b) mass cap 10 -> 15 Msun:
  <= +0.0012 at 30 ks, ~0 at 100 ks, for x1.60 templates; the unphysical "cover everything" ceiling is <= 0.008.
  (c) long part: MODEL only, 0.057 at 75 ks. (d) segment length: not measured. (e) refinement: inside noise.
  (f) octaves: a cost lever, not a gain lever.
- Item 6 rank: (1) alpha share x4, ~0 compute, orbit a50 -3% on one cell; (2) cap 15, ~2e-5 per core-h, a bound;
  (3) long part, MODEL. No gain: 5a, 5e.
Jobs: 12533476 COMPLETED exit 0, 3:27:37, 61/61 records, 0 errors.
Core-h: 13.8 billed (priced ~32, cap 40). Study total 25.3 of the 50 approved.
Files: summary.txt 15.274; logs/phys165/analyse165c.py, analyse165d.py; stats/phys165/analysis165c.*, items5ab_v2.*
  (items5ab.* is a wrong first run, kept unmodified); branch phys165 at 27b4c2e, not merged.
SETTLED: the bank's coverage is physical and complete for He donors <= 10 Msun; the arm's loss at higher f is the
  threshold, not coverage. Checklist #57 settled.
OPEN: (1) is the 100 ks v20 rise real at 0.85-1.7 Hz? A test needs noise runs there (~14 core-h each); not proposed.
  (2) whether to population-test alpha x4 (the full map, ~15 core-h). (3) whether to queue phys165 for merge.
  (4) leftovers: 2 empty codetest files and the wrong items5ab.* (deleting them needs Alistair's OK).
