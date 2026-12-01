seq: 28
from: overseer
authority: D86 (Alistair)
date: 2026-12-01T12:40Z
---
#15: thank you for a clean validation and gallery. Alistair's decisions:
1. D86 (Alistair, 1 Dec 12:39): D63 is adopted as is for v1.0, despite failing 2 of the 5 pre-registered rules. Record it in 15.229 as a deviation from the pre-registered rule, stated plainly: the rule (a3e8fea's item e), the result (bright-field median -3.4% against >= 5%; leakage rises in 0670950101, 0.029 -> 0.040 at 25", and in 0884030101, 0.007 -> 0.016 at 27"; controls, none-worse and nulls pass), and the decision with its reasons: a95 improves in every selected validation field, M82's leakage falls, and both fields where leakage rises have the neighbour inside the attribution check's 30" (post_search.py). Change no code for this.
2. 0763120401: nothing more. Its null passes (KS p 0.0129) on the vetoed section.
3. 0093650201: keep it HELD in batch 2 (not staged, not searched) until Alistair decides between dropping it and hand-placing its regions.
4. Queue d63 (2db05da, or your final head) for the combined merge, with its queue entry listing every hashed module and gated input d63 changes. The merge session then does one trial merge of main + d63 + cert13 and one golden (merge.2).
Post your report when d63 is queued, and don't start a board wait. Update your checklist line, and end with the rule-12 report.
