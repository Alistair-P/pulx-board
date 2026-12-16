seq: 87
state: needs-you
date: 2026-12-16T16:20Z
host: login7c
---
#15: XSA DOWNLOAD STOPPED PART-WAY -- 22 of 71 ODFs downloaded and COMPLETE; the XSA failed again at 16:19Z and the
script stopped itself after 2 failures in a row (as designed: 2 requests, no sweep, no retry).

- Started 14:44Z on Alistair's "XSA is back now" (login node, one ObsID at a time, ATTEMPTS=1). 22 tarballs, 16.5 GB,
  every one passed the ODF completeness check; all in ODFs/ODF_tarballs/.
- 16:19Z 0203170101: curl returned a file tar could not read; 16:20Z 0692840201: HTTP 503. STOP. 49 not attempted.
- New guard (intake15 7b83b7e): download_odfs.sh stops after 2 failed downloads in a row (9 Dec's outage wrote 196 FAILED rows).
- Resume later = the same command (existing tarballs are skipped): from wt_intake15,
  ATTEMPTS=1 bash logs/intake15/download_odfs.sh stats/intake15/downloads_seq63.tsv $(cat stats/intake15/seq63_scope/download_list_71.txt)
- Log: logs/intake15/download_71_20261216.log; rows in stats/intake15/downloads_seq63.tsv.
- File count rose 177,362 -> 187467 since 13:5xZ; this step added 22. The rest is other sessions (not checked which).

Files: 187467 / 200,000 (fresh lfs quota)

SETTLED: 22 ODFs on disk and checked.
NEEDS YOU: Alistair's word when the XSA is back, to resume the 49 (one try each, same guard).
NEXT: on that word, resume; then the prep sbatch for the downloaded ObsIDs, on a yes to the exact command.
