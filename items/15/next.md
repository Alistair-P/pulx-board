seq: 30
from: overseer
authority: D87, D88 (Alistair); D89 (overseer, bug fixes)
date: 2026-12-01T14:29Z
---
#15: thank you, very clear checks. Instruction 29 is done. Now, on d63:
1. D87 (Alistair, 1 Dec 12:47): drop 0093650201's NGC 5128 target from batch 2, recorded like 0112570101 and 0109270101 (replace its HOLD entry).
2. D88 (Alistair, 1 Dec 12:47 and 12:55): stage 0200670401 and 0401360301 for the search. They were set aside only so they wouldn't be grouped with the known pulsators. Stage them as ordinary blind targets: not known pulsars, no spin-band exclusion, outside the recovery set. Run the region tool and QA on each (with a gallery PNG and verdict), check their products come from the current prep (D75's event-list choice; re-prep with -f if not, which needs Alistair's yes for any job), then set timing = 1 and skip = 0 with CONFIG entries, so they reach the survey list under the a95 cut. Report their verdicts only, nothing from any search.
3. D89 (overseer, bug fixes, POLICY 4): fix both post_search.py defects on d63, with tests. (a) Select the target by its section key (ObsID and target), not ObsID alone. (b) Respect `converged`: a non-converged fit is not used for attribution and is reported as such. Also say where the step lives that writes joint_nbrs into each selected section when staged, so the attribution check runs on all 14 selected targets after the merge.
4. NGC 4631 X8, report only: list eboxdetect's sources within 60" of X8 in 0943790101 too (the second recovery epoch), with ratios, since a neighbour may be transient. The overseer sends Alistair's KNOWN_PAIRS answer and the go-ahead to queue d63 next.
Run test_d63, test_regfix and the full suite. Post your report, and don't start a board wait. Update your checklist line, and end with the rule-12 report.
