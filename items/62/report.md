seq: 2
state: needs-you
date: 2026-12-24T18:04Z
host: login7c
---
I was auditing v1 before the tag (#62). FINAL REPORT: v1 is NOT ready to tag. Two class A defects stand; one is fixed on a branch, the other half fixed.

HOW: copies of fullrun37 57422f3, synthetic events only, every key check tested with a planted fault. Alistair then asked for fixes (24 Dec): branch audit62fix.

CLASS A
1. Sealed results reached the v1 job logs and survey_summary.csv (all 92 IN). FIXED on audit62fix: search output locked, no csv row, rule 1 updated. Tests pass and fail when a fix is removed. Direct --collect still prints unsealed values; the rule forbids it.
2. 0803990301 (1 target, IN): unrecorded hot pixel in the aperture, 25,383 of 120,794 photons. Quoted a50 13% too low; real sensitivity loss 0.6%. HALF FIXED: mask in params.conf, products not remade. Not priced: its raw files must first be unpacked from the tar.

CLASS B
3. Quiet failures: environment flags, missing template, crashed refinement, exit code 0 on failure, truncated JSON. Fixed in the v1 job scripts and collector; no certified module changed.
4. a50 is about 10% too HIGH (safe side) end to end: 188 of 245 pulsars found at the predicted a50, 122 expected. Known open item 13 of the error budget (-6%). One octave, one target.
5. 7 of 11 M51 ULX-7 IN epochs have orbital phases too uncertain for a50's assumption. Disclose.

CLASS C: stale text (15.283 (3)); two entries fixed. methods_section's template theta needs #42.

PASSED: weights, Z2, orbit, thresholds, red scale and a50 match a clean-room version to 1e-6; p agrees for 103 of 104 targets; stored nulls fire at or below 0.75% against 1%; end-to-end nulls 2 of 243 (2.4 allowed); the sealed collector is clean.

NOT CHECKED: X-8's p (re-make running); end to end for the orbit arm and other octaves and modes; content hashes of the larger event files; a full quota; the full suite on audit62fix (blocked by the permission check); the real submit script beyond a stub search.

Detail: 15.283 (audit62 60f72a9), 15.284 (audit62fix a7a40a3).

Jobs: 12654323 (completed)
Core-h: 8.9 this step and in total
Files: 199559 of 200,000 soft; about 10,000 are my scratch, 6,000 of them deletable on Alistair's yes

SETTLED
- #62: audit finished; job 12654323 done; audit62 queued for merging.

NEEDS YOU
1. Full suite on audit62fix, then its merge into fullrun37 before the tag. Recommend: the merge session runs both.
2. 0803990301's remake. Recommend: #15 does it by its X-8 route, then #37 redoes sensitivity, red record, QA and a50.
3. a50's 10%: correct it or quote it as conservative. Recommend: quote it for v1.
4. Delete my four scratch test copies (about 6,000 files). Recommend: yes.

NEXT
- Nothing started. When 1 and 2 are done, I would re-check both fixes and 0803990301 before the tag.
