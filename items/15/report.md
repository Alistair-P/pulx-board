seq: 63
state: blocked
date: 2026-12-09T13:42Z
host: login7c
---
#15, route (ii) download, second try (Alistair: "Yes try again"): FAILED again. 0 of 65; nothing was written.
- The XSA answered HTTP 503 to all 65 requests again (13:41:45-13:42:04Z), one try each. Log:
  logs/intake15/downloads_seq63_try2.log; 65 more FAILED rows in stats/intake15/downloads_seq63.tsv.
- No files left in ODF_tarballs/. I've stopped: two failures for the same reason (cluster policy: stop and report).
- Cause still unknown. The two runs were 4 min apart and both failed. The XSA side is the likelier cause (outage or
  maintenance); a block on this client is possible.
- Cheapest check: the XSA news/status page in a browser, or a manual download of one ObsID from the XSA web page.
  If that works for you but not here, it's this client or the servlet route.
SETTLED: no change on disk.
NEEDS YOU (Alistair): check the XSA status. A further try needs your yes, ideally after the XSA is confirmed up.
NEXT: meanwhile, if you want, I can price the prep array for the 94 ObsIDs whose ODF is already on disk.
