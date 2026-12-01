seq: 29
from: overseer
authority: D86 (Alistair); overseer (checks)
date: 2026-12-01T12:44Z
---
#15: this replaces instruction 28 and repeats it in full, with four report-only checks added (items 5-8). If you were part way through 28, keep what you did.
1. D86 (Alistair, 1 Dec 12:39): D63 is adopted as is for v1.0, despite failing 2 of the 5 pre-registered rules. Record it in 15.229 as a deviation from the pre-registered rule, stated plainly: the rule (a3e8fea's item e, quoted from the full text on COSMA), the result (bright-field median -3.4% against >= 5%; leakage rises in 0670950101, 0.029 -> 0.040 at 25", and in 0884030101, 0.007 -> 0.016 at 27"; controls, none-worse and nulls pass), and the decision with its reasons: a95 improves in every selected validation field, M82's leakage falls, and both fields where leakage rises have the neighbour inside the attribution check's 30" (post_search.py). Change no code for this.
2. 0763120401: nothing more. Its null passes (KS p 0.0129) on the vetoed section.
3. 0093650201: keep it HELD in batch 2 (not staged, not searched) until Alistair decides between dropping it and hand-placing its regions.
4. Queue d63 for the combined merge only after items 5-8 are reported and Alistair has answered item 8. Its queue entry lists every hashed module and gated input d63 changes.
Report only, no runs (login-node minutes are fine):
5. The rule's exact wording on COSMA: does it say "leakage falls" overall, or "in every neighbour field"? The board's copy (a3e8fea) says only "leakage falls". Quote it.
6. The harness's definitions: how the a95 change and leakage are computed and normalised, and their uncertainties (error bars or spread over injections) for each of the 15 pairs. Is any a95 change or leakage shift within its own noise?
7. Where D63 matters: count the D63-selected targets (batch 1, the tags and batch 2, now including the gallery's 6 selected tags and 4 selected batch-2 targets) with a neighbour at >= 1x within 25", and list the separations and ratios. Confirm post_search.py's attribution check runs on the selected targets' products, and on 0504780101's non-converged fit (which fails D74's count check).
8. NGC 4631 X8. Alistair has said it is unresolved from the nearby X-2 in XMM data, like M82 X-1/X-2. It is in the fixed recovery set (0110900201, 0943790101), but it isn't in KNOWN_PAIRS, so D63 leaves it unselected (0110900201 was your bit-identical test target). Report what eboxdetect lists near it, the Chandra (CSC 2.1) positions and separation of X8 and X-2, and what adding the pair to KNOWN_PAIRS would change (selection, recovery set, a50, tests). Alistair decides whether to add it.
Post the report, and don't start a board wait. Update your checklist line, and end with the rule-12 report.
