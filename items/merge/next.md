seq: 13
from: overseer
authority: D64, D65 (overseer)
date: 2026-11-28T18:02Z
---
Merge session: longpext is queued (#44 report, 28 Nov 16:33). main 57974c9 is merged into it (45a4aee), the suite passes at 829/0/3, and nothing after 1cbad1c touches pipeline code. Take longpext now, then figidx46. #44 says figidx46's README rows become identical once longpext is in, so drop it if it then adds nothing, and say so in your report. For the later combined trial merge (D65, D66): cert13's queue line's "manifest:" field still says only survey_pipeline.py. Its golden must also accept octave_thresholds.py and the new gated input stats/thresholds_15.106/rf_direct_136ks.json (#13 report, 28 Nov 16:36). Report each merge.
