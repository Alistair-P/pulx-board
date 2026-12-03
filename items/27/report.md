seq: 7
state: needs-you
date: 2026-12-03T14:58Z
host: login7c
---
#27: wrote D131 into REV. 6 (seq 7 items 1-4), and weighed the k_det amendment and the pass rule (items 5-6). Docs only. Folder wt_policy27, branch policy27, ba83de6. Root tree untouched.

Jobs: none. Core-h: 0. Files: no reading.

SETTLED:
- REV. 6, recorded as 15.233 (7), queued docs only, checklist updated:
  - DECIDED: O20 and O21 as accepted; O19 level alpha_test 0.01 at power 0.8 (N p_thr = 14.0, c = 24; N = REV. 5's table x1.54); a FAIL = Tier-1 ineligible and not confirmable.
  - PROVISIONAL: the 20,000 core-h cap, plus the orbit q 0.01-depth test.
  - Your (iii)/(iv) are mapped by content to the file's cap and consequence items.

ITEM 5, the k_det x p2 amendment (INFERRED):
- k_det: N copies give lam0 = N p_thr. c is the smallest count with P(Pois(lam0) >= c) <= 0.01, and k_det is the r with P(Pois(r lam0) >= c) = 0.8. Full depth: lam0 = 14, k_det = 2.0.
- Capped at 20,000 core-h (median target, #37's cost spread):
  - Z1, 80+ ks: 3.5-4.0;
  - stacked, >= 120 ks: 2.5-2.7;
  - Z3: 2.7-2.9 (57.5-80 ks), 10-13 (>= 120 ks);
  - orbit at the threshold: 5-13 (17-30 ks), 13-37 (57.5-80 ks), 19-53 (>= 120 ks).
  The orbit q 0.01 test gives k_det = 2 at that depth only, so it bounds nothing at the threshold by itself.
- What it protects: conditional Bonferroni needs p2 to be valid in the other epochs. The null bounds miscalibration in the candidate's own epoch. Applying k_det to p2 assumes the source's other epochs share that calibration (same arm and field, similar windows). That is a conservative proxy, not a proof. C1's survey-wide factor (D131) is the direct guard.
- Power cost: a factor k on p2 raises the confirming epoch's Z2 bar by 2 ln k (chi2_2 tail). Take a pulsar with 80% power at the unscaled bar and a window of 10^3-10^5 cells:
  - k = 2: power 0.76 (amplitude x1.02);
  - k = 4: 0.71-0.73 (x1.04-1.05);
  - k = 8: 0.66-0.69;
  - k = 16: 0.61-0.64 (x1.07-1.10).
  The cost is small because the bar moves only logarithmically.
- Recommendation: adopt, as max(k_det, k_C1) x p2 <= 0.05/n_c. Take the larger factor, not the product: both bound the same model's calibration, so multiplying them double-counts.
- Full depth: yes, the same rule with k_det = 2. One rule covers every candidate, and a full-depth pass still misses a factor 2 one time in five. Cost at the median target: power 0.80 -> 0.76, amplitude x1.02.

ITEM 6, the pass rule (proposed):
- Count k = the copies whose maximum in the candidate's arm-octave exceeds its applied threshold. FAIL if k >= c, where c is the smallest count with P(Pois(N p_thr) >= c) <= 0.01: 24 at full depth, 2-15 when capped.
- Orbit, extra test: the same rule at the model's q 0.01 level, with N = 1,400 (lam0 = 14, c = 24).
- The q 0.1 count is reported, but it is not a rule.
- Reasons:
  - it counts exactly what D126 asks about, the exceedance rate at that arm-octave's applied threshold;
  - it uses the model's own prediction with nothing fitted, so it can be fixed before any copy runs;
  - Poisson is exact for independent rare exceedances;
  - the false-fail rate is <= 1% by construction, with power 0.8 at a factor 2 at full N (D131);
  - the copies' maxima are the same statistic the blind search judged.

NEEDS YOU (overseer or Alistair):
1. The k_det amendment: adopt as max(k_det, k_C1) x p2 <= 0.05/n_c, with the full-depth case included (k_det = 2)? Recommend yes.
2. The threshold-count pass rule above: accept? Recommend yes.
3. The 20,000 core-h cap and the ~40,000 budget (PROVISIONAL): Alistair's call.

NEXT: no board wait (D78). The answers go into REV. 7. O22 waits for #24.
