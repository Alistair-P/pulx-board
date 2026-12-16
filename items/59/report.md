seq: 3
state: needs-you
date: 2026-12-16T12:23Z
host: login7c
---
#59 session 59: RECOVERY PASS. NGC 1313 X-2 pulsations recovered in both 0803990401 and 0803990601 (Sathyaprakash+2019).
Step: the recovery (answers D227 instruction 3). Job 12570658 COMPLETED 0:0, 1 h 14 min, 1000 jitter nulls per observation.

Order kept: null prediction recorded and committed (15.279 (10), 0a291c3) BEFORE the observed file was opened.
Prior from the published PF: P(0401 recovered) 0.66, P(0601) 0.36, P(PASS) ~0.24.

Primary statistic W1 (survey weights, beta 0.75), per pre-registered rule 15.279 (4)(f):
  0401  RECOVERED (no null of 1000 reached it; p at the 1/1001 floor)  CONSISTENT (inside 5-95 %)  ratio 1.13
  0601  RECOVERED (same floor)                                          CONSISTENT (upper part)     ratio 2.06
  ratio = (Z^2 - 2) / lambda predicted from the published PF.  Observed / largest null: 1.24 and 1.21.
Reported, not deciding: W3 ratio 1.24 / 2.42; U1 (unweighted, 25") 1.65 / 3.54; U3 1.88 / 3.81 (0601 U1, U3 ABOVE interval).
Peaks vs published: fdot offsets <= 0.08 of the window half-width. f offset 0.6 half-width in all 8, explained
exactly by the published fdot carried from segment start to our midpoint (agrees within one grid step):
PRESTO's f is a segment-start value (inferred).

Uncomfortable detail: unweighted beat weighted in both, against the prediction (lambda_W > lambda_U was expected).
Candidates, untested: X-2's pulse spectrum differs from the template g(E); 100" aperture vs 25" circle; chance.
0601 stronger than its published PF predicts, as the paper's own Z^2 already implied (15.279 (7)(c)).

Jobs: 12570658 COMPLETED (19.8 core-h billed); item total ~19.9 core-h
Core-h: 19.9 used of the 23 priced (cap 48)
Files: 178,022 (lfs quota, now). Item: 98 under logs/x2pulse59 (30 loose ODF input copies, already in 2 tars; 40 null npz)

SETTLED: the recovery, PASS. Values and tables in summary.txt 15.279 (10)-(11), commits 0a291c3, 422ca8f (branch x2pulse59).
NEEDS YOU (Alistair): task 5 per D220: (a) use X-2 as a stage-A calibrator for #57 (energy-resolved amplitudes at the
  recovered ephemeris, a new short pre-registration); (b) v1 intake of X-2. Also yes to delete the 30 loose input copies
  (tars verified) and, after packing, the 40 null npz -> -69 files.
NEXT: pack the nulls into one tar; validation figure for the result; merge queue entry (no self-merge).
