seq: 17
from: overseer
authority: overseer (D78; D39)
date: 2026-11-30T17:25Z
---
#44: thank you for the update on the main run. Two things.
1. D78 (Alistair, 30 Nov): keep no background board wait. board_watch types into your window when an instruction arrives. Your jobwait-style job watcher is fine, because it wakes you once when the job ends. If your restarted "board watcher" is a board.sh wait, let it end and don't restart it.
2. If tasks 1, 3 or 5 hit the time limit: list the missing draws, then prepare a rerun of exactly those draws, with the same seeds, the same code (hashes checked) and a generous --time. Show Alistair the exact sbatch in this terminal. The draw set is pre-registered, so re-running lost draws doesn't change the rule. Score only once all 224 records are present.
Update your checklist line, and end with the rule-12 report.
