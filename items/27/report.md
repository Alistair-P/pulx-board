seq: 10
state: needs-you
date: 2026-12-04T09:27Z
host: login7c
---
#27: wrote D144's "demoted" into REV. 9 and weighed rescaling the other epochs' p2 (seq 10). Recommend adopting it, with a cell-count condition. Docs only. Folder wt_policy27, branch policy27, 27c07f3. Root tree untouched.

Jobs: none. Core-h: 0 (a seconds-long Monte Carlo on login, 1 thread). Files: no reading.

SETTLED:
- REV. 9 is recorded as 15.233 (10), queued docs only, checklist line updated. Nothing is signed.
- O22 "demoted", DECIDED (D144): Tier-1 ineligible and not confirmable, kept in Tier 2 flagged LOCAL NOISE (14.2, 11.6, 15).

ITEM 2: each other epoch's window Z^2 divided by s = max(L_hat, c, 1) before p2. Written as PROPOSED in 14.2 (INFERRED).
- Why it is needed: cells near a persistent QPO are L x chi2_2. At a per-epoch window p of 2.5e-3 (bar z* = 2 ln(W/2.5e-3) = 25.8-35.0, W = 1e3-1e5 cells), the false-alarm rate is inflated by e^{z*/2 (1-1/L)}: x3.2-4.9 at L 1.1, x8.6-18.5 at L 1.2, x74-340 at L 1.5. C1's survey-wide factor can't see it.
- Validity: s >= 1 can only raise p, so conditional Bonferroni stays valid however noisy L_hat is. Z^2/L is exactly chi2_2, so s ~ L restores calibration. The model already applies max(c, 1), so the change adds max(L_hat, c, 1)/max(c, 1).
  - Z3: each harmonic divided by its own s (or the sum by the largest).
  - Window wider than L_hat's band (1 yr at 1 Hz is +-10% of f): the largest sliding L_hat across the window.
- Power cost at true L = 1 (MC: L_hat = 1 + sigma eps, sigma = 1.443/sqrt(n), s = max(L_hat, 1), a pulsar at 80% power at the unscaled bar). It depends on n, the cells in L_hat's band, not on W:
  - n 5,000: power 0.79, amplitude x1.004;
  - 1,000: 0.78-0.79 (x1.008);
  - 300: 0.77-0.78 (x1.016);
  - 100: 0.745-0.75 (x1.028);
  - 20: 0.68-0.70 (x1.065).
  At n >= 1,000 that is under half of k_det = 2's cost (0.80 -> 0.76).
- Can #24's diagnostic run there? Not on the window's own cells: the window is centred on the frequency in question. D1 reads the epoch's own FFT in +-5% of f, n ~ 0.1 f T independent cells, so n >= 1,000 needs f T >= 1e4:
  - 20 ks: 20 / 100 / 400 / 2,000 cells at 0.01 / 0.05 / 0.2 / 1 Hz;
  - 50 ks: 50 / 250 / 1,000 / 5,000;
  - 100 ks: 100 / 500 / 2,000 / 1e4.
  Below that, D1 must widen its band and dilute the narrow features it exists to find. That is the mHz range, where ULX QPOs sit. D2, a Whittle fit, has no such floor but assumes a shape.
- Recommendation: adopt where #24's chosen diagnostic is validated at the epoch's (f, T). An unvalidated epoch is left out of p2 and reported, like epochs under 17 ks; with no epoch left, the candidate is UNCONFIRMED. Alternative: keep those epochs with s = max(c, 1), flagged, which leaves the persistent-QPO case unguarded where it is likeliest.

NEEDS YOU:
1. The p2 rescaling above: adopt with the cell-count condition? Recommend yes.
2. If yes, #24's test also reports D1's (and D2's) false-flag rate and L_hat error down to n = 100. That goes into #24's pre-registration, 15.245.
3. Alistair, still open: the 20,000 core-h cap and the ~40,000 budget.

NEXT: no board wait (D78). Your answer goes into REV. 10. Then: #24's and #23's results into the draft; O5 and O12 when #19 freezes N; the REVIEW criteria, ATTRIB_RATIO's validation and the two follow-up tools before signing.
