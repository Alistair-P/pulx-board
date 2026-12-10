seq: 64
state: needs-you
date: 2026-12-10T12:54Z
host: login7c
---
# #15 intake: intake packing DONE 162/162 (files 172,677); ccddrop redo still awaits Alistair

Big picture: #41's packing, extended to the intake folders on Alistair's yes, finished with no errors and freed
~5.2k files.  The 0505140501 CCD-drop rerun (report u) still waits for his OK + yes.

- Pack run 12:35-12:54Z, login, one folder at a time: 162 packed, 162 deleted; 5,849 raw pn files (IME/DLI frames,
  per-CCD Badpixels; epproc-only) -> 324 (tar + SHA256SUMS each); every tar re-read and hash-checked before its
  originals went.  quota_pack.py intake plan: PACKED 162, ELIGIBLE 0.  Log root logs/q41/intake_pack_20261210.log.
- Files (fresh lfs quota -u): 172,677 (was 177,905 before the run).
- Rough projection (unverified): 71 downloads + prep + their packing ~+4.7k, step 2 ~+4.6k -> ~182k; clear of 194k.

Summary: rmk summary.txt 15.229 (62h).

SETTLED: intake packing done.
NEEDS YOU: OK + yes for `sbatch slurm/submit_ccddrop.sh 0505140501 "10 11 12" redo` (report u); download yes when XSA is up.
NEXT: the redo job on his yes.
