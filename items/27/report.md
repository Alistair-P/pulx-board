seq: 5
state: needs-you
date: 2026-12-03T14:22Z
host: login7c
---
#27: O18-O23 for Alistair's decision, as instruction seq 5 asked, plus the jitter copies a factor-2 test would need. Docs only. Folder wt_policy27, branch policy27, 4d62453. Nothing changed.

Jobs: none. Core-h: 0. Files: no reading. The full OPEN blocks, verbatim, are in wt_policy27/logs/policy27/O18_O23_text.md.

SETTLED (section 15 rows verbatim; then my recommendation and its reason):
- O18 | stacked arm's coherent refold (D105) | report-only / supporting evidence / Tier-1 condition |
  Rec: supporting evidence. It uses the number without costing the stacked arm the drifting-phase signals it exists for.
- O19 | candidate-specific null | per copy: full search / candidate's arm / arm-octave; copies; FAIL -> Tier-1 ineligible / REVIEW / veto; pass rule |
  Sub-parts (11.3):
  (i) each copy runs (a) the full v1 search, (b) the candidate's arm, every usable octave, or (c) its arm-octave only;
  (ii) copies: 200, or more where the price allows;
  (iii) a FAIL means (a) Tier-1 ineligible and not confirmable, kept in Tier 2 flagged "null fails", (b) REVIEW, or (c) veto;
  (iv) 11.3's pass rule (>= 31/200 over q 0.1, or >= 3/200 over threshold), or another fixed now.
  Rec: (i)(b), (iii)(a), (iv) as written. (ii) is revised below: the arm-pooled N. A FAIL doubts the thresholds, not the photons, so it shouldn't veto. (b) is 1/4-1/12 of (a)'s price.
- O20 | targeted searches in other epochs | window bound; min-p Sidak / Fisher; epochs with own candidate; < 17 ks |
  Rec: physical bounds (nudot_max + beta_orb 1e-3), Sidak, an epoch with its own candidate excluded and reported, < 17 ks excluded for now. An extrapolated window missed 13/23 real pairs (15.97), and intermittent pulsars favour min-p.
- O21 | survey-level statement | conditional Bonferroni p2 <= 0.05/n_c / Fisher with N p_obs / none |
  Rec: conditional Bonferroni. It is valid for any n_c and needs no p_obs code (none exists).
- O22 | consequence of a C2 local-noise flag | report / REVIEW / Tier-1 ineligible / re-scored |
  Rec: wait for #24's step 1. Re-scoring needs its own null calibration; REVIEW is the fallback.
- O23 | attribution outcome (D63 check) | report-only / re-assign or "unresolved" / REVIEW |
  Rec: re-assign; report BLENDED as unresolved. The significance belongs to the photons, and this names the right source.

FACTOR-2 MISCALIBRATION (Poisson, INFERRED). A one-sided test needs this many expected exceedances under a correct model: 9.1 (test alpha 0.05, power 0.8) or 18.6 (alpha 0.01, power 0.9). Copies N = that / design rate. Per-octave rates assume an equal split over ~10 octaves; rf_table's real split differs.
- At the candidate's own arm-octave threshold:
  - Z1 (R1) ~8.6e-4 per octave: N = 10,600 / 21,600;
  - Z1 (R0) or stacked ~4.3e-4: 21,200 / 43,300;
  - Z3 ~1.2e-4: 76,000 / 155,000;
  - orbit 6.25e-5 (recorded): 146,000 / 298,000.
- Pooled over the arm's octaves (the arm's union, the same copies under O19 (i)(b)):
  - Z1 R1 (0.00855): N = 1,060 / 2,180;
  - Z1 R0 or stacked (0.004275): 2,130 / 4,350;
  - Z3 (0.00095): 9,600 / 19,600;
  - orbit (0.0005): 18,200 / 37,200.
- Arm-only price per copy (11.7 basis, coherent + stacked together): mean 0.82-1.02 billed core-h; median by span 0.015-0.02 (17-30 ks) to 3.2-3.9 (>= 120 ks). Orbit: mean 2.9-11.8.
- Price per candidate (mean target):
  - Z1 octave: 8,700-22,000 core-h;
  - Z1 pooled: 870-2,200;
  - Z3 octave: 62,000-158,000;
  - orbit octave: 0.4-3.5 million (not feasible);
  - orbit pooled: 53,000-440,000.
  A >= 120 ks target costs ~4x the mean; a 17-30 ks target ~1/50.

NEEDS YOU (Alistair):
1. Decide O18-O23: accept, amend, or leave open until signing.
2. O19 (ii), my revised recommendation: N = 2,200 for Z1 and stacked candidates (an arm-pooled factor-2 test at alpha 0.05, power >= 0.8; ~1,800-2,200 core-h at the mean target). 200 for Z3 and orbit candidates (gross failures only; a factor-2 test there is out of reach). A per-octave factor-2 test is feasible only for Z1, at ~10^4 copies. C1 (#23), across many observations, is where threshold-depth calibration belongs.
3. C4 (#26): no session, declare it "not done"? Recommend yes (unchanged).

NEXT: no board wait (D78). Your answers go into REV. 5 with #23 and #24's designs.
