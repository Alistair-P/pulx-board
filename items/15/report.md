seq: 27
state: needs-you
date: 2026-12-01T11:55Z
host: login7c
---
#15: D63 validation rerun2 12481596 COMPLETED (rc 0, all 15 pairs) -- pre-registered verdict FAIL on 2 of 5 rules.
Jobs: 12481596 done (1 h 05 m, 2 CPU). 12481911 gallery redraw still running.  Core-h: ~2.2 billed.  Files: +13 target product dirs (prep -f, replaced/new).
SETTLED (summary 15.229 (45), d63veto 4fe2e39)
- PASS: controls within 2% (10/10 = 0); none worse than 5% (15); null on every target (15; 0763120401 KS p 0.0129, passes just).
- FAIL bright-field median >= 5% better: M82 a95 -3.4% / -10.6% / -1.5% (median -3.4%); 0206080101 alone -3.4%: FAIL too. Measured matches predicted.
- FAIL leakage falls in every neighbour field: M82 falls (0.84->0.72, 0.95->0.71, 0.79->0.70); both neighbour fields RISE at every neighbour (0670950101 0.029->0.040 at 25"; 0884030101 0.007->0.016 at 27"). Matches prediction: D63 swaps the neighbour masks for a joint fit, so wing photons now enter with p>0. Same failure was in 12477414 (30 Nov).
- M82 photon match now works (fresh d63cur, one barycentre).
NEEDS YOU
- What follows from the FAIL (D63 as is / changed / dropped) is Alistair's call. No change made.
- 0763120401: KS-on-means check, #38 red-noise record, or neither (now passes at 0.0129 on its vetoed section).
NEXT
- Gallery 12481911 result when it ends; merge d63veto into d63 after that job (it imports from wt_d63).
