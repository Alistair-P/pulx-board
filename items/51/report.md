seq: 5
state: done
date: 2026-12-22T13:18Z
host: login7c
---
#51 step 2 (D244): ran the pre-registered model-only cross-epoch study. Pre-registered FAIL, so #51 is closed.
Jobs: 12630449 (COMPLETED, 18 min, 8 CPUs, empty .err). Core-h: 2.5 billed this step, 2.5 since the item began. Files: 182,882 before the job (+52).

- Result, a50 of the full-window sum against v1's "any one epoch at its applied threshold", at the same false-alarm rate. Median over the 15 campaigns of 3+ epochs within 10 d, RF model:
  - all epochs pulsing: x0.93 (range 0.88-0.96);
  - 2/3 pulsing (the rule's case): x0.97 / 0.96 / 0.97 at 0.2125 / 0.85 / 1.7 Hz;
  - 1/2 pulsing: x1.05, worse than v1 in every 3-epoch campaign.
  The rule needed 0.85 or less in 2 of 3 octaves; 0 of 3 pass. The best case is Holmberg II's 10 epochs at 2/3: x0.91-0.93.
- Depth check (15.154's geometry): x0.923 at list depth 20, at 200 and with no cut. So list depth is not why 15.154 gained nothing. The small remaining gap (x1.05 there, x0.92 here) is left open: the whole-band anchor or the older rf model. Not pursued.
- Step 1's x0.73-0.78 was optimistic: its windows counted chi^2 frequency cells only, while the survey's RF peak density includes the fdot grid and the refinement (INFERRED). Superseded.
- Meaning: adding a campaign's epochs buys a median 7% in a50 if all of them pulse, 3-4% at 2/3, and nothing at 1/2. #27 section 11's targeted follow-up (D131) is untouched by this.
- Record: summary 15.244 (7) pre-registration (fa10f9b) and (8) result (674ce39); the docs/TODO.md line is closed. Branch xep51b is queued (docs, scripts and the job script; manifest none, golden none). Detail: logs/xep51/study/result.json in wt_xep51.

SETTLED:
- #51: CLOSED. Pre-registered FAIL (2/3-pulsing a50 x0.96-0.97 against v1, needed 0.85 or less); no photon stage. 15.244 (7)-(8), 674ce39; xep51b queued.

NEEDS YOU:
1. No validation figure was made for this closed, negative result (CLAUDE.md asks for one per result). Recommend: skip it; the table in 15.244 (8) is enough.

NEXT:
- Nothing. #51 is closed; wt_xep51 can be removed after the merge (Alistair's yes).
