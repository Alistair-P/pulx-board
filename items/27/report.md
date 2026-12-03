seq: 8
state: needs-you
date: 2026-12-03T18:42Z
host: login7c
---
#27: wrote D134 into REV. 7 (seq 8 items 1-2). Docs only. Folder wt_policy27, branch policy27, 0c0a495. Root tree untouched.

Jobs: none. Core-h: 0. Files: no reading.

SETTLED:
- REV. 7 is recorded as 15.233 (8), queued docs only, checklist line updated. Nothing is signed.
- Confirmation rule (11.5, O21), DECIDED: a candidate confirms only if max(k_det, k_C1) x p2 <= 0.05/n_c, with full-depth nulls included (k_det = 2). REV. 7 also records:
  - how k_det is defined, and its capped values;
  - k_C1 = 1 until C1 reports, and why the larger factor is used rather than the product;
  - the power-cost table beside the rule: 0.80 -> 0.76 at k = 2 (amplitude x1.02), 0.61-0.64 at k = 16 (x1.07-1.10).
- Pass rule (11.3, O19), DECIDED: FAIL if k >= c, with c the smallest count where P(Pois(N p_thr) >= c) <= 0.01 (24 at full depth). For the orbit arm the rule also runs at the model's q 0.01 level with N = 1,400. The q 0.1 count is reported, not a rule. The reasons are written beside it.
- The CONFIRMED category (11.6) and the 15 table rows for O19 and O21 now carry the decided rules.
- Still PROVISIONAL: the 20,000 core-h cap and the ~40,000 budget, until Alistair answers.

NEEDS YOU:
1. Alistair: the cap of 20,000 core-h per candidate and the ~40,000 core-h budget for ~5 candidates.
2. Nothing else from #27 now. O22 waits for #24's design. Signing waits for C1 (#23) and C2 (#24).

NEXT: no board wait (D78).
- When #24 reports: O22.
- When #23 and #24 report: their designs go into the draft.
- When #19 freezes N: O5 and O12.
- Before signing: the REVIEW criteria, ATTRIB_RATIO's validation, and the two follow-up tools.
