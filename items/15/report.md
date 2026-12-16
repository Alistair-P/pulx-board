seq: 88
state: needs-you
date: 2026-12-16T20:08Z
host: login7c
---
#15: XSA DOWNLOAD DONE -- 69 of 71 ODFs on disk and COMPLETE; 2 INCOMPLETE (kept as .incomplete, prep ignores them).
Prep of the 69 is BLOCKED by the file quota, not by anything else: a decision for Alistair.

- Resumed 16:28Z on Alistair's "XSA appears to be working"; ended 20:07Z, no failures, guard not triggered.
  Today 72 rows, 54.6 GB (incl. this afternoon's 22). Login node, one at a time.
- INCOMPLETE: 0109980101 (16 MOS files listed in its ODF summary but absent from the XSA tar),
  0110930101 (1 pn ODI file absent -- the same gap that kept it out of batch 2).
- QUOTA: prep adds ~102 files per ObsID (measured, batch 3: 55-160) -> 69 x 102 = ~7.0k on top of 190558
  -> ~197.8k, past run_batch's 194,000 guard (and past the policy line). So not in one go.
  Options: (i) prep in rounds of ~25 with intake packing (quota_pack intake, the #41 way) after each;
  (ii) pack first whatever else is packable, then one batch; (iii) wait for #61's MOS round (+~1.7k) to settle first.
- Log: logs/intake15/download_71_20261216b.log; rows in stats/intake15/downloads_seq63.tsv.

Files: 190558 / 200,000 (fresh lfs quota)

SETTLED: 69 ODFs on disk and checked.
NEEDS YOU: Alistair: how to fit the 69's prep into the quota (i/ii/iii); what to do with the 2 incomplete ODFs.
NEXT: on his choice, the exact prep sbatch for the first round, for a yes.
