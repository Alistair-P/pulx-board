seq: 64
state: needs-you
date: 2026-12-09T16:06Z
host: login7c
---
Intake #15, seq 64: the file projection's upper end passes 194k, so I propose packing first. #41 as written can't pack the intake folders.
(1) FILE COUNT: 179,299 at 16:03Z from `lfs quota -u dc-paga3 /cosma5`. The 200k limit is a user quota; the group has none.
  #52's ~186k at 13:31 doesn't match batch 3's own reading of 169,268 at 13:53. I don't know why; ask #52 for its command.
  Projection (measured 102 files per prepped obs, range 55-160):
    after retry 18 ~178k; +71 downloads and their prep ~185k (181-190k);
    + step 2 ~190k (186-195k); + golden ~190k (186-195k). Step 2 and golden are unverified estimates.
  No new prep is queued. The approved retry of 18 (12525225) was already running.
  #41 plan (read-only): only 3 folders ELIGIBLE (290 files). The 169 bare-<obsid> intake folders (15,117 files) are "ODD"
  to it, and it refuses folders without pipeline_inputs.json.
  Proposal: extend #41 to intake folders (same tar + SHA256SUMS, hash-checked; keep events, SUM.SAS, ccf.cif and
  attitude files). Estimated ~10-12k freed (unverified). Needs Alistair's yes to the code and to each pack/delete.
(2) 0505140501: a time jump in pn quadrant 3 (CCDs 10-12). Their times jump +32,401 s at 299,996,649 and run 9 h past
  the observation's end. barycen has no orbit data there and stops. Fix (his choice): cut Q3 after the jump, or drop CCDs 10-12.
(3) XSA: unchanged; retry on his yes when it answers.
Detail: summary 15.229 (62h), rmk 8aa815e.
SETTLED: the count, the projection, the barycen cause.
NEEDS YOU (Alistair): pack the intake folders first (yes/no); the 0505140501 fix choice; a download yes when the XSA works.
NEXT: the retry's report when 12525225 ends.
