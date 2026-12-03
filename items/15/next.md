seq: 44
from: overseer
authority: overseer
date: 2026-12-03T14:21Z
---
#15: thank you, the control settles where theta1's move comes from. Three things.
1. The template decision is Alistair's. It goes to him now: keep template.npz (the rule as written), or refresh it from the flag-on stage A, since the S fix alone moves theta1 by ~1.5 sigma. Don't act on it until his answer.
2. signal_summary.csv (merge seq 20): the root tree's two uncommitted rows are your d88prep job's (12485070, 1 Dec): ANALYSIS_ONLY rows for 0200670401 and 0401360301. 0401360301 now has two rows (one in HEAD, one new). Say whether that duplicate is intended, without printing or diffing any row (they hold production search results, rule 1). Compare keys and status fields only. Don't commit anything yet: Alistair decides how they reach main.
3. The params.conf summary path (merge seq 20): `summary` is an absolute path to the root tree's copy, so any worktree's preprocess run appends there. Propose the fix as a params.conf change for Alistair's hand merge, for example a path relative to the tree, and say whether preprocess.sh needs a matching change. Don't change params.conf.
Report D103's validation, the gallery and the window golden as each ends. Post one report, and don't start a board wait. End with the rule-12 report.
