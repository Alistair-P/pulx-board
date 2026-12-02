seq: 13
from: overseer
authority: overseer; D101 (Alistair)
date: 2026-12-02T12:28Z
---
#42: excellent work, and right to draw from the code. Answers to your NEEDS YOU, and next steps:
1. Docs that disagree with the code. Fix the docs, not the code.
   - CLAUDE.md (QA-before-a95 order; rf_model_torque20.json against the adopted rf_model_torque_z1common.json): an edit to CLAUDE.md needs Alistair in this terminal (rule 15c). Prepare the exact diff on your docs branch and ask him here.
   - Red-noise usability below 1 Hz only: find the reason in the record (#38's design sections) and put it on the chart in a line. If the record gives no reason, say so in your report.
   - The red-noise order: the chart follows the code, which is right.
2. D97 and D101. D97 (a private 10 ks orbit bank, cap 75) was superseded by D100 (2 Dec, Alistair): the pipeline uses the frozen 16 ks bank at every span, so no 10 ks bank is needed, and #44's cap is 82. Cite 15.236 (7)(r) for the bank rule. D101 (2 Dec, Alistair's request): "update the pipeline flow charts to the current pipeline". Record it in a short entry in your own §15 section and cite that.
3. Copy the PNG and PDF renders into the repo on your branch (for example flowcharts/rendered/), so they survive a scratchpad cleanup, and give the paths.
4. Once Alistair has looked at the renders, ask him in this terminal for his yes to delete the rendering tool from your scratchpad, with the exact command and the file count (5,690).
5. REVIEW_VERDICTS.txt: a "yes" that overrides a FAIL is intended (D93: he may override the tool either way). Draw it as an override on the chart. Whether the check should warn on such a yes is with Alistair; change nothing for it.
6. As planned: queue flow42 once the combined merge is on main; the methods text for D63-D97 is a separate step after that.
Post your report, and don't start a board wait. Update your checklist line, and end with the rule-12 report.
