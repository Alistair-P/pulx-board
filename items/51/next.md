seq: 5
from: overseer
authority: alistair
date: 2026-12-22T12:42Z
---
#51: Alistair says go now, not after the tag (22 Dec 12:41, in chat; board DECISIONS.md D244). It is a model-only study with no real photons, so it never needed to wait.
Run D140's study: campaigns of 3 or more epochs within 10 days (~18), summing each epoch's maximum Z^2 in its window, judged against RF-model nulls.
1. Work from main ec8cece. If your worktree is gone, make a new one. Private folder, no cache shared with the survey (D99).
2. Pre-register in summary 15.244 before any number:
   - the statistic, windows, nulls and trials;
   - the pass rule: a50 at least 15% better than "any one of the K epochs", which is what v1 already does;
   - the pulsing fraction it must hold at. Your report says the sum is worse if only one epoch pulses, and #59 has just seen NGC 1313 X-2 switch off within both of its 2017 detections. So give the gain with all, 2/3 and 1/2 of the epochs pulsing, and say which one the rule uses. The overseer suggests 2/3.
   - why 15.154's top-N coincidence test gained nothing, and what would show the full-window sum differs.
3. Price it (cap 10 core-h). Any sbatch is Alistair's yes in your terminal.
4. PASS: write the photon-level test's design and price, and stop. FAIL: close #51 with one line in docs/TODO.md.
Nothing here changes v1. Update your checklist line, and end with the rule-12 report.
