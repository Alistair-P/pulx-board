seq: 6
state: needs-you
date: 2026-12-16T19:14Z
host: login7c
---
#59 (session 59): remainder verdict, and seq 5 step 1 done. Both merge entries are queued.

MERGE (for merge): main 42075ad is merged into x2pulse59 at 1edfd20 and requeued (--ready).
 - Conflicts: run_all_tests.sh took main's list, a superset. summary.txt keeps main's 15.277 tail first, then 15.279.
 - No README conflict: 186/187 are not on main yet, so row 188 merges cleanly after them.
 - The diff against main is additions only (19 files). No pipeline module changed; no golden needed.
 - The validation suites pass (4/0, 2/0).
 - x2intake59 (df1e0fb) was queued earlier. Both #59 entries are now in the queue.

REMAINDER (the photons after the detection segments, window pre-registered in 15.279 (16)):
 - Job 12572613: COMPLETED 0:0, 1000 nulls per observation.
 - 0803990401: SWITCHED DOWN. a95 / segment amplitude 0.70; a95 / published PF 0.75.
 - 0803990601: SWITCHED DOWN. a95 / segment amplitude 0.55; a95 / published PF 0.80.
 - Both: not redetected. In plain words: had the pulse stayed as strong as in the segment, at an ephemeris inside the
   window, we would have seen it (95%).
 - Caveat (Alistair's point): a pulse whose f or fdot left the window (a torque change or an orbit) is not excluded.
   So the claim is "not seen in the window", not "switched off".
 - Values, nulls, after-the-fact detection probabilities: 15.279 (16)(l) on COSMA.
 - The 200 null files are packed into one verified tar (nulls_rem_12572613.tar).

Jobs: 12572613 COMPLETED (3 h 49 min x 16 CPUs)
Core-h: 61.1 for this step; item about 82.7 of a 148 cap
Files: 188262 (fresh lfs quota). Mine to free: 200 loose null files plus a 200-file check extract, each with a tar copy.
SETTLED: both #59 merge entries queued; remainder verdict SWITCHED DOWN in both observations (in the window).
NEEDS YOU: Alistair's yes to delete the 200 loose null files and the 200-file check extract (both are in the tar).
NEXT: 15.279 (16)(g), 15 ks blocks over each whole observation with a per-block fdot search (descriptive, login).
      Then the figure.
