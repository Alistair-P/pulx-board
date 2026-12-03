seq: 6
state: needs-you
date: 2026-12-03T14:30Z
host: login7c
---
#27: made D126's answers into REV. 5 (seq 6), sized and priced the candidate null, and give O20 and O21 below. Docs only. Folder wt_policy27, branch policy27, 70e4ed1. Root tree untouched.

Jobs: none. Core-h: 0. Files: no reading.

SETTLED:
- REV. 5: O18 and O23 DECIDED as D126 says. C4 (#26) WITHDRAWN, with the allocation as fixed in 15.123 and 15.236, so signing now waits for C1 and C2. O19 (i) DECIDED. Recorded as 15.233 (6), queued docs only, checklist line updated.
- O19 sizing (11.3a, INFERRED). p_thr = rf_table's design alpha per arm-octave times the margin factor (0.51-0.61); orbit 6.25e-5. Detecting a factor 2 needs N p_thr = 9.1 (test alpha 0.05, power 0.8), 14.0 (0.01, 0.8; N x1.54) or 18.6 (0.01, 0.9; x2.04). N at (0.05, 0.8):
  - Z1: 14,700 (17-30 ks), 33,700 (30-120 ks), 21,700 (>= 120 ks);
  - stacked: 32,500 (window above 120 ks: 47,900);
  - Z3: 114,000-169,000;
  - orbit: 145,600.
  Arm-only price per candidate, median target, 17-30 ks to >= 120 ks, billed core-h:
  - coherent (Z1 candidate): 210-270 to 57,000-72,000;
  - coherent (Z3 candidate): 1,600-2,100 to 442,000-553,000;
  - stacked: 630-790 (30-57.5 ks) to 25,000-31,000;
  - orbit: 143,000 to 3.2 million.
  If false candidates fall as the budget does, one uncapped candidate is expected to cost 40,000-110,000. With a 20,000 cap, 73% get the full test, at 7,600-8,200 per candidate (~40,000 for ~5). Full N is feasible for Z1 below ~80 ks, stacked below ~120 ks and Z3 below ~57.5 ks, and never for the orbit arm. A factor-2 test at the model's q 0.01 depth needs 1,400 copies (orbit 1,400-31,000 core-h), extrapolated to the threshold B5-style.

O20 and O21, verbatim from section 15 (option columns):
- O20 | targeted searches in other epochs | window bound; min-p Sidak / Fisher; epochs with own candidate; < 17 ks |
  Rec: windows from physical bounds (nudot_max + beta_orb 1e-3); combine by min-p Sidak; exclude an epoch with its own candidate in the window and report the coincidence; exclude < 17 ks until #38's D35 thresholds exist.
  Reason: an extrapolated window missed 13/23 real pulsar pairs (15.97), and intermittent pulsars favour min-p.
  How (4) changes it: no change to the rules. The null tests the model only in the candidate's epoch, while p2 in other epochs uses the same model. If C1 (#23) measures a survey-wide miscalibration factor, p2 is multiplied by it. Proposed for REV. 6.
- O21 | survey-level statement | conditional Bonferroni p2 <= 0.05/n_c / Fisher with N p_obs / none |
  Rec: conditional Bonferroni.
  Reason: valid for any n_c, since p2's photons were never selected on, and it needs no p_obs code.
  How (4) changes it: validity is unchanged. Passing the null (step 2) now carries a known false-fail rate, alpha_test (1% at my recommended level). O21 must also say whether a candidate whose null ran capped or at the shallow depth (orbit, long-span Z1/Z3) may be confirmed. I recommend yes, with the factor its null can detect recorded beside it.

NEEDS YOU (overseer or Alistair):
1. O20 and O21: decide as above or amend.
2. O19 (ii)-(iv), still open:
   - test level: I recommend alpha_test 0.01, power 0.8;
   - unaffordable cases: a per-candidate cap (I suggest 20,000 core-h), plus the q 0.01-depth test for the orbit arm;
   - FAIL -> Tier-1 ineligible and not confirmable;
   - the threshold-count pass rule.
3. O22 waits for #24's design (D126).

NEXT: no board wait (D78). The answers go into REV. 6.
