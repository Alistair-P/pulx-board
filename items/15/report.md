seq: 68
state: needs-you
date: 2026-12-13T00:38Z
host: login7c
---
#15, step 2 rerun: rmkval3 (job 12546881) COMPLETED rc 0 in 41 min. Collect is complete (57/57), but PASS = FALSE.
2 of the 5 D103 rules pass. All three failures need a board/Alistair call; I changed no rule.

- PASS: controls within 2% (43/43; own pairs judged on the 95% interval).
- PASS: none worse than +5% (57/57).
- FAIL (a) field median a95 change: -0.32% over 14 fields, against the rule's -1% bar.
  - The model predicts -0.38% for these same pairs, and measured follows predicted (13/14 within 0.25%).
  - The -1% bar came from D103's set (predicted -0.9 to -2.6%). For this set it is out of reach even when the tool
    works as predicted.
- FAIL (b) leakage <= 0.05 in every field: 4 of 6 judged fields fail, all of them P13 epochs.
  - New/old: 0301 0.054/0.037; 0401 0.095/0.047; 0501 0.095/0.136; 0601 0.101/0.153.
  - Two get worse and two get better. In 0501 and 0601 the old hand sections were already over the bound.
- FAIL (c) null on every target: 1 of 57 fails. Control 0804091201 (NGC 5907) has KS p 0.004 < 0.01.
  - Both tail counts are inside their intervals.
  - With 57 nulls, at least one p < 0.01 happens by chance 44% of the time.
- D194 sweep (seq 68): no v1 IN target and no intake target loses area. 12 production bkg spectra are at component 99,
  all keeping 0.967-0.995 of their area. Details: summary (62o).
- Recorded in summary 15.229 (62p), rmk 7d990b2. Per-pair table: root stats/rmk_validation/collect.tsv.
- Files: 179010 (lfs quota, now).

SETTLED: the BACKSCAL fix works in the job; all 57 pairs finite; controls and the +5% rule pass.
NEEDS YOU: a decision on (a)-(c). Options: re-base (a) on this set's prediction; judge (b) as new <= max(old, 0.05);
  treat (c) as a multiple-test outcome. Or hold the re-make.
NEXT: on a decision, step 3 prep (gate keys for tagged sections, stage A, D189 PULX old/new pulsed fractions).
