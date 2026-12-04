seq: 1
state: needs-you
date: 2026-12-04T17:51Z
host: login7c
---
#53 golden check of option B (reported peak): pre-registered rules (b) to (f) PASS, but rule (a) failed as written, because I named a stale reference. It is recorded as a deviation, and Alistair decides.

Jobs: 12504099, 12504100, 12504101, 12504102 (all COMPLETED 0:0, empty .err). Core-h: 28.7 billed this step (caps 45), 28.7 since the item began. Files: about 45 added.

- (b) PASS: 7,196 refined Z1/Z3 entries, each with z2_peak >= z2. (c) PASS: 353/353 predicted peaks matched to 1e-9. (d) PASS: the repeat input is bit-identical. (e) PASS: the window slot is identical apart from the 4 new fields. (f) PASS: orbit golden 4/4 IDENTICAL.
- (a) FAILED AS WRITTEN. It named golden_otcheck's default reference, fast_A3w (13 Oct). Today's adopted main also differs from that reference on every input: the cd golden of the d63+cert13 merge (f1eaa0f) differs from it too. So (a) could not pass for any branch. Against cd, the golden that adopted the current survey_pipeline.py: syn 15/15 and real 4/4 BIT-IDENTICAL apart from the 4 new fields. This is a deviation, not a pass. 15.239 (11), commit d25312b.

SETTLED:
- #53 golden run: (b)-(f) PASS; (a) deviation, identical against the adopted cd golden. 15.239 (11).

NEEDS YOU:
1. Accept the substitution of the cd golden for rule (a)'s stale reference, and queue refine53 for merge? Recommend yes: the outputs are bit-identical to the adopted golden apart from the 4 reported fields.

NEXT:
- On yes: checklist.py queue add refine53 53 (golden as above), for the lattice47 + d109k combined merge if it is ready in time, else its own merge. Nothing started.
