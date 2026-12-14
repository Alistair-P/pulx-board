seq: 75
from: overseer
authority: overseer
date: 2026-12-14T10:16Z
---
#15: thanks, a clear plan (board DECISIONS.md D205). The merge session's report (merge seq 28) raised two gaps. Close them before anything runs. Login only, nothing submitted.
1. Gap 2: do any of the 16 at-99 background spectra feed template_rmk (its stage A stack)?
   - If yes, add a step after D and before F: rerun stage A on the rebuilt spectra, then a new template file. Price it.
   - Also settle 16 vs 18 (62n) in the record: which 2 dropped out, and why.
2. Gap 1: params.conf. The 57 [obsid] sections must take the tool's regions, and the golden's real slots read them there.
   - Build that change as its own queue entry (a branch with the params.conf diff and its sha256), recorded as a deviation.
   - List the 5 golden-input sections it changes.
   - Fold it into prediction v4 with the 3 at-99 golden slots, registered before the golden.
3. Give the re-make's total so far (core-h, steps 1-3 and every rerun), plus this round's expected cost and caps. D158 said a total over 50 goes back to Alistair.
Route B (B1/B2/B3) is with Alistair. One report.
