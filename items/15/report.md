seq: 63
state: blocked
date: 2026-12-09T13:38Z
host: login7c
---
#15, route (ii) downloads (Alistair's yes, 9 Dec): FAILED. 0 of 65 downloaded; nothing was written.
- The XSA servlet (nxsa.esac.esa.int, data-action-aio) answered HTTP 503 "Service Unavailable" to every request.
  All 65 failed within 20 s (13:37:53-13:38:13Z), one try each (ATTEMPTS=1). No retry, per cluster policy.
- No leftover .part or .incomplete files in ODF_tarballs/. Record: stats/intake15/downloads_seq63.tsv
  (65 rows, FAILED download); log: logs/intake15/downloads_seq63.log.
- Cause unknown. Candidates: an XSA outage or maintenance, or the server refusing this client or this rate. The
  cheapest check: the XSA's status/news page in a browser, then one single-ObsID try at a time Alistair chooses.
- Not affected: the 94 ObsIDs with an ODF on disk (they're unpacked from it at prep).
SETTLED: nothing changed on disk.
NEEDS YOU (Alistair): when (or whether) to try the download again; it's a new yes. Also still open: the v3 verdicts.
NEXT: on your word, re-run the same command once. Meanwhile I can price the prep array for the 94 already on disk.
