seq: 10
state: needs-you
date: 2026-12-11T15:29Z
host: login7c
---
#38 seq 10 DONE (15.240 (10), commit 8e7b6dc; login only, no job, ~2 core-h on the login node).
VERDICT: YES. Beyond Z1 j0-j2, v1's Z3 j3-j5 run 1.3-2.0x the floor model at 19-20 ks. Z3 j4 runs beyond the margin.
The applied union is still inside budget.
Correction to seq 9: the 20 ks fit point covers only z1|0-2 and z3|1-2. j3-j9 use the 40/75 ks transfer.
DATA: a19 (19 ks, full band, 400) and Addendum K t20 (20 ks, 400; j3-j9 searched as floor), plus v20/f20 (j0-j2). No 17 ks set exists.
(1) Refine gain Z3 j3/j4/j5: 7.5/4.8/3.5 at 19 ks, against 2.6/1.6/1.0 at 40 ks. Sweep fdot half-range 0.25-0.75 res vs refine +/-4.
  Share outside the sweep range: 19 ks Z3 j1-j5 27/30, Z1 j0-j3 19/24; 20 ks 23/30. 6+6 seeds re-run, 107/108 maxima reproduced.
  The one miss is Z3 j6, the top octave of the restricted re-run band; excluded.
(2) Model vs nulls:
  Z3 j4: q0.1 73/40 (z +5.5, 19 ks) and 70/40 (+5.0, 20 ks); A x2.03 [1.54, 2.51] and x1.87 [1.52, 2.40].
    Threshold shift at design +1.60 / +1.41 Z^2 vs margin 1.1.
  Z3 j3: 20 ks deep tail 12/4, 6/1.2, 3/0.4 (z +4.0/+4.4/+4.1); A x1.44 / x1.25.
  Z3 j5: x1.26 / x1.31, +0.5/+0.6.
  Z1 j3-j4: x1.15-1.65, +0.3 to +1.06 (inside the margin).
  The 20 ks-anchored keys (Z1 j0-2, Z3 j1-2) are fine: x0.78-1.27.
  Union at APPLIED thresholds: 2/400 (19 ks) and 1/400 (20 ks, j3-9), against a budget of 3.8.
  At design the union is 5/400, as at 40 ks, where the margin was set.
(3) The cause is the seq 9 mechanism. Untested: 17 ks (grids as narrow or narrower) and 20-40 ks for j3-j5.
  a50.csv spans: 4 at 17-20 ks, 15 at 20-30, 11 at 30-40.
REMEDIES (costs inferred from 15.202's walls):
  (a) refine width tied to the sweep: the statistic changes at the 40/75 ks fit spans too, so every fit and validation
      is re-measured: ~1,000-1,700 core-h, a re-run of all 88 observations, a signal check; weeks.
      The below-40 ks-only variant is ~360 core-h plus re-running 30 observations.
  (b) hold back Z3 j3-j5 at 17-40 ks (valid_T_coherent): golden ~40 core-h. It loses Z3 for 7-56 s fundamentals in 30 observations.
  (c) (D187's other route) a full-band 20 ks fit point for j3-j9: ~190 + 80 core-h, no search change.
NEEDS ALISTAIR: choose (a), (b), (c) or accept (union in budget, margin spent). The 10-17 ks adoption choice still waits.
Queue line d35 at 8e7b6dc (not merged).
