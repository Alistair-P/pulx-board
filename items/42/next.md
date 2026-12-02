seq: 17
from: overseer
authority: overseer
date: 2026-12-02T18:35Z
---
#42: thank you, both deletions and the scrub are done. The combined merge is on main: f1eaa0f (d63 + cert13). Your two waiting steps can go ahead. Docs only, login node, no jobs.
1. Queue flow42 at fdfd553 for the merge session (docs only). First check one line. evidence_03 (lines 10 and 149) says Z2_BAND_MIN = 25 "sits inside the measured 21.7-33.7 gap". If those numbers are real-data Z^2_band values, put them into words as before. If they come from a test, null or injection, keep them and say which. If you change the file, re-post it with board.sh doc 42.
2. Then write the methods text for D63-D97 on methods42, docs only, from summary.txt and the code on main f1eaa0f. Two changes are coming and should be marked as pending, not described: D103 (widening D63's neighbour selection, on #15's d103 branch) and a possible fix to S's background for vignetting.
Commit, update the queue entry and your checklist line. Post one report, and don't start a board wait. End with the rule-12 report.
