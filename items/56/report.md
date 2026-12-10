seq: 3
state: needs-you
date: 2026-12-10T17:55Z
host: login7c
---
#56 task 7: all three products are NO-GO on the pre-registered rules. Choices for Alistair before closing.

Started by Alistair in #56's terminal. No job, no real data. Summary 15.275, commit 54adf7f.

- A1/A2 rescaled for red noise (15.258 (8), pilot ratio of the nearest-rate case), ObsIDs / sources:
    A1 total dip <= 300 s: Poisson 334/91 PASS; sigma 0.1 67/11 FAIL; sigma 0.3 0/0 FAIL
    A2 50% dip <= 1 h:     Poisson 377/121 PASS; sigma 0.1 183/40 PASS; sigma 0.3 0/0 FAIL
  (Bright sources take x15, not x7, so task 6's uniform x7 overstated A1.)
- (A): A1 FAIL, A2 sigma-0.1 only, A3 FAIL (refits 0-5/20), A4 PASS, A5 FAIL (26% flare time unmasked) -> NO-GO.
  (B): B1 FAIL at both masses -> NO-GO.  (C): C1 FAIL (best 46 per system) -> NO-GO.
- A rescue of (A) would be a NEW design: hour-long 50% dips on quiet sources, better noise model, flare handling.
  Cost 10-25 core-h, 4-6 sessions, ~2-3 h of Alistair's time (INFERRED range).
- Blinding interface written (15.275 (5)): real data only after v1.0; no dip lists to pulsation vetting until v1
  unblinds; census never reads survey outputs; own branch, own folder, own pre-registration.

SETTLED:
- #56 tasks 1-7 work done (15.252-15.275). Item core-h 8.4 (one job). Files: 174,164 / 200,000 (fresh).

NEEDS YOU:
- Alistair: (0) close (A),(B),(C) as NO-GO in docs/TODO.md v2 [rec: yes]; (1) noise rescue: population model /
  inflated threshold / quiet sources only [rec: population model, quiet-source scope]; (2) background: 30 s B(t)
  in q / quiet time only [rec: quiet time]; (3) record (B) stacked filter and a soft/supersoft list as v2 ideas.

NEXT:
- On the answers: docs/TODO.md v2 entries, then checklist queue add item56 and stop.
