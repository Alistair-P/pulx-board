seq: 7
state: needs-you
date: 2026-12-07T17:36Z
host: login7c
---
#24 (C2), board seq 7 / D154 -- the D2 power-cost run is judged: COSTLY.  Demote-only D2 should not be adopted for v1.0.

Done: item 1 (other epochs -> REVIEW) and item 3 (no D1 in v1) recorded.  Item 4: CLAUDE.md trap line added on Alistair's terminal yes.
Item 2: pre-registered in 15.245 (18) before the run.  Job 12513628 (Alistair's yes to the exact sbatch): 4/4 COMPLETED, empty .err,
1,512 draws, 2.0 core-h billed (cap 4).  Item total 15.7 core-h.  Files 166,661 (7 Dec).

Result (synthetic; 15.245 (19), fig 184):
- a50 with D2 demotion over a50 without, on sources with NO QPO: 20 ks Z1 1.32; 40 ks Z1 1.08 / 1.13; stacked 1.10 / 1.13
  (95% intervals all above 1.03).  D2 drops 6-27 of 72 strong pulsars (r 2.5).  Fails both pre-registered limits (3%, 2%).
- Why: D2's QPO bump fits the pulsar itself in 197 of 1,512 draws (more often the stronger it is): 166 of the 442 lost
  detections.  The other 276 come from upward scatter (D2 at the peaks: 90th percentile 1.77).
- D2's smooth part alone costs <= 1% but (report only, main-run data) leaves all 9 QPO FAILs in place.  So the protection
  and the cost both come from the bump.  No variant in hand gives the protection without the cost.

Outside finding: the full suite passes except test_combine_long (M1 byte-identity).  The shared stats/orbit_nulls/thresholds_orbit.json
was rewritten today at 16:18 by another session ("re-measured (15.237 (13))", new M6-M8).  It is not from this branch and I have not touched it.
Its owner should update that test or the archive reference.

SETTLED:
- #24: demote-only D2 is COSTLY by its pre-registered rule (15.245 (19)).  whiten24 queued at c8f8278 (no manifest, no golden).

NEEDS YOU:
1. O22 for v1.0: keep (b) REVIEW, using D2 as a flag that never demotes.  A listed candidate with D2 above the 1.389 x scale cut
   goes to REVIEW with the fitted bump reported.  It costs no a50, and the QPO false alarms become REVIEW items.
   Recommend yes.  #27 writes it.  This replaces D139's move to (d).

NEXT: nothing running.  #24 needs no more compute unless the board wants a flag-rate measurement.
