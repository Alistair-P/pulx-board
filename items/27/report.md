seq: 9
state: needs-you
date: 2026-12-03T23:57Z
host: login7c
---
#27: wrote D139's O22 decision into REV. 8 (seq 9). Docs only. Folder wt_policy27, branch policy27, 2c150bf. Root tree untouched.

Jobs: none. Core-h: 0. Files: no reading.

SETTLED:
- REV. 8 is recorded as 15.233 (9), queued docs only, checklist line updated. Nothing is signed. O18-O23 are now all DECIDED.
- O22 (14.2), DECIDED (D139): (b) REVIEW now. If C2's test passes (#24), (d) demote-only. REV. 8 records:
  - now, or if C2's test fails: a C2 flag sends the candidate to REVIEW, with the local power spectrum among the criteria;
  - once C2's test passes: the applied threshold u x max(c, 1) becomes u x max(L_hat, c, 1), on listed candidates only, after the search. It never adds or promotes a candidate, and the search layer is unchanged;
  - why L_hat is never used to lower a threshold: an n-cell scale has a 1.443/sqrt(n) error, x670 in false alarms at n = 100 (#24);
  - #24's proposed test, to be fixed in 15.245: D1 or D2 chosen by power at 1% false flags, plus the q 0.1 and q 0.01 counts within [0.67, 1.5] of L(f)'s prediction (Holm);
  - D139's reason: narrow features, x4-x400 in the octave's false-alarm rate while c and the KS barely move.
- 11.2 gains step 4a and 11.6 a LOCAL NOISE category. CONFIRMED also needs "not demoted by O22". The 14 C2 row carries #24's step 1 and D139's plan.

NEEDS YOU:
1. Confirm what "demoted" means. #27's reading (INFERRED): Tier-1 ineligible and not confirmable, kept in Tier 2 flagged "local noise", like O17 and O19. Recommend yes.
2. Scope: O22 acts only in the candidate's epoch, and p2 from other epochs is not rescaled by L_hat. D139 doesn't cover p2. Recommend leaving it so, since C1's factor already guards p2.
3. Alistair, still open: the 20,000 core-h cap and the ~40,000 budget.

NEXT: no board wait (D78).
- When #24 reports: its diagnostic and pass/fail go into the draft.
- When #23 reports: its design goes into the draft.
- When #19 freezes N: O5 and O12.
- Before signing: the REVIEW criteria (now including the local spectrum), ATTRIB_RATIO's validation, and the two follow-up tools.
