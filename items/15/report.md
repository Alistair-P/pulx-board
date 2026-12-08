seq: 58
state: needs-you
date: 2026-12-08T13:07Z
host: login7c
---
#15 intake (board ID 15): step 1 DONE -- job 12518217 COMPLETED rc=0 in 17.7 min (0.3 core-h); gallery ready for Alistair's verdicts

- 59/59 region results; all 54 packed observations now have pn_clean.fits linked; 59/59 A2 panels drawn, 0 failed.
- 1 selected by D103: 0164560901 NGC2403-ULX (packed; its joint fit runs in step 2).
- QA: 49 PASS, 7 REVIEW, 3 FAIL (all on the counts check).
  - REVIEW: M51 ULX-7 x5 (diffuse emission, shrunk aperture, bkg match), CenA 0724060801 (small window), P13 0861600101 (shrunk).
  - FAIL 0164560901: only because its fitted S waits for step 2's joint fit (aperture net 2754). Expected.
  - FAIL 0883780101 (net 492) and 0883780201 (net 724, 92% soft protons): faint P13 epochs, radius cut to 30" by a neighbour. Look real.
  - 0884220401's earlier FAIL (net -683) was the missing pn_clean: now PASS, net 8021.
- Restored on Alistair's yes: 21 archived files so the 11 d63c reused_from chains resolve (checked: 11/11); +2 unneeded neighbour files kept, deletion is his call.
- Recorded: wt_rmk summary 15.229 (62a) and (62c), commit b9ff4a3.
- Step 1 cost so far: 0.6 (failed run) + 0.3 = ~0.9 core-h, under the 2.5-4 expected.
- Gallery: stats/region_review_gallery_rmk/v2 (59 PNGs).

SETTLED: step 1 complete.
NEEDS YOU: Alistair's verdicts on the gallery (REVIEW_VERDICTS.txt, D93), especially the 7 REVIEW and 2 P13 FAILs.
NEXT: step 2 (tagged CONFIG, in-place restore of packed members, joint fits incl. 0164560901, D103 validation, register (62b)) after his verdicts; each sbatch on his yes.
