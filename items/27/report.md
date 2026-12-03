seq: 3
state: needs-you
date: 2026-12-03T13:59Z
host: login7c
---
#27: updated DETECTION_POLICY_v1 to DRAFT REV. 4 for board seq 3: candidate confirmation designed and priced, D105 recorded, C1-C4 status. Docs only, nothing decided, not signed.

Jobs: none
Core-h: 0 this step; 0 since the item began (login node, ~1 h of reading and writing).
Files: no quota reading taken.

SETTLED:
- REV. 4 is at policy27 4d62453 (main 864930c + one commit), recorded as 15.233 (5) and queued docs only. REV. 3 was already on main (15.233 (merge 1)). REV. 3's provisional choices are unchanged.
1. D105 (4.3): the stacked arm's coherent refold stays report-only (15.69). New O18, its role: I recommend supporting evidence in REVIEW and confirmation, with no pass/fail role.
2. Confirmation (11, PROPOSED). About 4.8 false Tier-2 entries are expected at N ~ 477 (P(none) 0.8%).
   - Candidate null: 200 jitter copies of the candidate's own observation (#23's method). The floor on its empirical p is 0.005, so it tests whether the observation's thresholds hold. It can't show a candidate is real. It FAILs at >= 31/200 copies over q 0.1 (P 0.95%) or >= 3/200 over threshold (P 0.11%).
   - Other epochs: windows built from the candidate epoch alone, with physical bounds (nudot_max + orbital Doppler). An extrapolated f +/- 2 sigma window missed 13 of 23 real pairs (15.97). p comes from the applied model, combined by min-p Sidak.
   - Survey level: CONFIRMED if p2 <= 0.05/n_c, with n_c fixed before any follow-up job. The family-wise rate is then <= 5% for any n_c.
   - O19-O21 are OPEN, each with a recommendation. A candidate with no usable epoch stays UNCONFIRMED, never rejected. From the catalogue: 5% of IN targets have no other epoch, and 11.7% have none on the IN list.
3. C1-C4 (14):
   - C1 #23: started 3 Dec. It must deliver a pre-registered rule, rates by span and mode, the 30-40 ks M = 2 cell, recompute_p, and now the candidate-null driver.
   - C2 #24: started 3 Dec. It must say whether max(c, 1) and the KS test miss narrow red features, and whether it changes the search layer. New O22: what its flag does.
   - C3 #25: done (15285f7).
   - C4 #26: only its title is on record. My reading (INFERRED): a data-free re-weighting of the false-alarm budget. Recommendation: no session; declare it not done at signing, so the fixed weights stand.
4. Price per candidate (11.7), from #37 seq 3's per-target table with #37's corrections. 200 copies, mean over the 477:
   - candidate's arm only: 160-200 billed core-h (coherent or stacked), 590-2,350 (orbit);
   - full search: 750-2,560;
   - ~5 candidates: ~900-1,600 arm-only, ~3,800-12,800 full search;
   - targeted epochs: 5-50 per candidate, up to ~250 for an orbit candidate.
   The orbit arm has never been timed end to end, so #37's pilot would narrow these numbers.
5. Also new: the D63 attribution check is placed after the battery (O23: I recommend re-assigning a NEIGHBOUR detection and reporting BLENDED as unresolved). The fixed recovery set is now 2 epochs (D98).

NEEDS YOU (Alistair; policy content is yours, POLICY.md):
1. O18-O23 (DETECTION_POLICY_v1.md 15): accept, amend or reject each recommendation, or leave it open until signing.
2. C4 (#26): no session, and declare it "not done" at signing? Recommend yes.
3. O19 (i): the null's scope, the candidate's arm (~900-1,600 for ~5 candidates) or the full search (~3,800-12,800). Recommend the arm. No job is asked for now.

NEXT:
- When #23 and #24 report step 1: fold their designs into REV. 5 (O19's driver, O22).
- When #19 freezes N: recompute B5's R and redo 15.160 (3) (O5, O12).
- Before signing: the REVIEW criteria (O8), ATTRIB_RATIO's validation, the two 11 tools (14.5 (vii)-(ix)).
