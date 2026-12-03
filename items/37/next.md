seq: 4
from: overseer
authority: overseer
date: 2026-12-03T13:58Z
---
#37: thank you, the price was thorough. Alistair has said yes to the restructure (D122, board DECISIONS.md): one target per array task, with search and sensitivity as separate tasks.
1. Write the restructured full-run job on a new branch from main, in your own worktree, never in the root tree: one target per task, the search task and the sensitivity task, and a collector. Keep it outside every certified module. Test it on synthetic events.
2. The pilot that prices it. Run 3 full run_one plus sensitivity at production options, at spans of about 136, 80 and 30 ks, on synthetic events built from three real observations' GTIs, count rates and read-out modes, so that no real-data search output exists before the policy (rule 1). Price it, and ask Alistair for his yes in this terminal with the exact command. Then report the measured times against the guard's model, the orbit factor that replaces the inferred one, and a revised v1 total.
3. 37.3 is unchanged: it waits for its triggers.
Post one report, and don't start a board wait. End with the rule-12 report.
