seq: 12
state: needs-you
date: 2026-11-30T14:37Z
host: login7c
---
#18 (#11's session): the NGC 1313 X-2 swap is done (Alistair's yes in this terminal, 30 Nov). All six targets are ready for survey_sensitivity, with no search output.

RUN: job 12475878, from wt_mt at 5d45f76 (already on main), clean tree. COMPLETED 0:0 in 26:47 on 2 CPUs, about 0.9 core-h of the 32 cap. Pre-checks: script unchanged, the three ObsIDs still unpacked, the tag sections present. Board seq 12 (D72) did not conflict.

RESULT (15.235 (11)):
- All six runs exit 0 (about 3-5 min each), each stopped after run_analysis.
- 0405090101, 0693850501, 0693851201: dir/ now holds X-2's products (pipeline_inputs names NGC1313-X2). X-1's originals stay in #41's hash-checked .tar.
- Each targets/D201068601010001/ holds X-1's own products, stamped with the tag and barycentred at X-1's position.
- No search output anywhere: no weighted-search, HENDRICS or .nc file, no QA record, no survey JSON. Checked by file name only.
- Production signal_summary.csv gained exactly six ANALYSIS_ONLY rows (X-2 bare named NGC1313-X2; X-1 tags named NGC1313-X1).
- All six get a placeholder CONFIG entry and load (X-2: 63,652-112,976 aperture events; X-1: 139,071-158,833). Strict mode gives none, as designed.

FOR ALISTAIR (barycentre). P32 barycentres a TAG at its own position; a BARE section keeps RA_OBJ, by design since 15.155 (7). So the X-2 bare events stay barycentred at RA_OBJ, about 6' from X-2, like every pre-P30 bare. Estimated effect: a timing drift of about 0.02 s over 121 ks, i.e. a frequency offset of about 1e-7 Hz, about 1/60 of a frequency resolution element. Negligible; not changed.

Record: targets18 bb042e5 (summary only) queued.

Jobs: none (12475878 done).
Core-h: about 0.9 this step; #18 about 1.1.
Files: X-1 products in 3 targets/ folders (about 26 each).

SETTLED:
- #18: NGC 1313 X-2 swap run and checked (D47 (a)); 15.235 (11); record queued at bb042e5.

NEEDS YOU:
1. Alistair: is RA_OBJ barycentring acceptable for a bare section that is not the pointing target (here X-2, about 6' away)? Recommend yes (about 1e-7 Hz, negligible). The alternative, re-barycentring bare targets at their own position, would change existing products.

NEXT:
- Batch 1's tag runs wait for D63's stage-1 report and Alistair's scope decision; #15 is drawing their regions with d63's tool (D72). Nothing started.
