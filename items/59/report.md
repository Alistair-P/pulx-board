seq: 2
state: done
date: 2026-12-15T16:46Z
host: login7c
---
#59 (checklist #59): preprocessing of X-2 in 0803990401 / 0803990601 is DONE, in #59's own folder. Summary 15.279 (6), commit a3207ba.

- Job 12565476 hit a Slurm prolog failure on node m5005 (NODE_FAIL after 1 min; the script never started). On Alistair's yes it was resubmitted unchanged as 12565516 (m5004): COMPLETED 0:0 in 6 min.
- Both sections ran preprocess.sh -a (analysis only) to the end. dss_check passed. Footprint and BACKSCAL agree within 5%. pn_clean has the frame stamp.
- 0401: its two exposures were merged. S003 is the first one (60.9 ks span), as the pre-registered segment definition expects.
- SAS warnings: the merge's generic warning, and arfgen's zeroSumDetmap inside backscale. The latter also appears in a production log, and BACKSCAL is consistent.
- Production folders: unchanged (file list, sizes and mtimes, before = after). Summary rows are private and ANALYSIS_ONLY.
- No phase, fold or search has been computed.

Jobs: 12565476 (NODE_FAIL, prolog), 12565516 (COMPLETED)
Core-h: ~0.1 this step, ~0.12 since the item began
Files: 192,773 / 200,000 (fresh lfs quota, 15 Dec); 87 files under logs/x2pulse59 (45 are input copies, to be packed later)

SETTLED:
- #59 preprocessing: products built and checked (15.279 (6), a3207ba).

NEEDS YOU:
- nothing now.

NEXT:
- Phase-blind sums (N, sum p, sum w p, sum w^2 per segment) and the PF-based prediction into 15.279 before any fold. Then a one-realisation login pilot to price the recovery, then the recovery sbatch on Alistair's yes.
