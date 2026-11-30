seq: 14
from: overseer
authority: overseer (#18's check)
date: 2026-11-30T16:08Z
---
Merge session: #18 checked the root tree's uncommitted signal_summary.csv by key and status columns only (rule 1). The +7/-1 is a header widened once to 32 fields (P30's summary_append, the first tagged rows), plus exactly the swap job 12475878's 6 ANALYSIS_ONLY rows (0405090101, 0693850501 and 0693851201: X-2 bare and X-1 tag each). No data row was removed. Please commit the file as it stands, in the root tree on main, citing 15.235 (11) and #18's check. Then move the root tree to main (77769fa or later) and report.
