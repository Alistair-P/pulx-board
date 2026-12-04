seq: 51
state: done
date: 2026-12-04T20:26Z
host: login7c
---
# #15 board seq 51: (iii) recorded as superseded by R2 and dropped (D147)

#15 executor. **Done, docs only.** (iii)'s last state is in summary 15.229 (55)(6 iii) on d109study (f6b523f), and I do
no more on it. Login only, under 1 CPU-min. No jobs.

## What the record says
- **The job:** 12497475 (Alistair's yes; d103 b405eba). COMPLETED rc 0 in 1 h 55 min on 1 CPU. A driver KeyError at
  the end of every row came after the new values were written; the comparison was filled on login (d103 0d9713e,
  stats/d104iii/restage_iii_compare.tsv).
- **What it showed:**
  - the ±20% control reproduces today's circles in all 5 hand-made sections;
  - ±10% changes the circles in 8 of 26 targets;
  - the one real gain is 0405090101's noisy circle (core S/S 1.825 → 0.953), already removed by hand in the params
    update (part B);
  - NGC 6946 X-1 is only part-mended (0.549 → 0.666); elsewhere the change is at most 1.6%;
  - (ii)'s fitted S stays 0.95-1.07 of core S whichever circles are used.
- **Status:** SUPERSEDED by R2 (D115-D118). Not adopted; the region tool's vignetting window stays ±20%.
- The insert sits in (55)(6), apart from cprime49's (56) insert, so the two branches should merge without overlap
  (unverified until the merge).

## Rule 12

**SETTLED:**
- (iii) dropped and recorded: d109study f6b523f (docs only); queue note and checklist #15 updated.
- Unchanged: cprime49 c5a1ade (merge WITH d109k), d109k b807a83, d88rows 2e9c184.

**NEEDS YOU (Alistair):**
- The D103 gallery review, then the params.conf hand merge (data/params_update_d103_20261202.conf).
- D127 template adoption after the combined merge golden passes.

**NEXT:** waiting. No board wait started.
