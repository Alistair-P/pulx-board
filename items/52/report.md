seq: 11
state: needs-you
date: 2026-12-08T16:47Z
host: login7c
---
#52 seq 11 (D169): (ii) run, pre-registered in summary 15.262 (written first; renumbered from 15.261, which is item56's). Verdict: NOT SUPPORTED, by MOS1 alone.

M51 ULX-7 0830191601, 2-10 keV, 20-70" residual as a fraction of S, vignetting-only B -> particles unvignetted:
   MOS1: -16.7% +- 2.2%  ->  +3.6% +- 1.7%   (B 586 -> 276)   vs pn +8.8% +- 1.2%: diff 5.2%, window 4.2%: OUT
   MOS2: -11.9% +- 2.1%  ->  +6.6% +- 1.7%   (B 598 -> 278)   diff 2.2%: IN
The split turns both residuals from clearly negative to positive, the sign pn shows. MOS1 misses the 2-sigma window by 1.0% of S.
Not tested: the central CCD's 2.4% live-fraction difference and the b(E) shape (both named beforehand).
Hard-band b_split / b_vign on every camera: M51 0.47 / 0.47, NGC 6946 0.46 / 0.39, M31 0.61 / 0.52, M82 0.79 / 0.87,
Ho IX 0.95-0.97 (Full Frame) and 0.86-0.90 (Small Window). Where particles dominate, the vignetting-only outer-CCD B is ~2x too high in the hard band.
That B is in use only for Small Window cameras (bkg = outer CCDs). Full Frame and Large Window use pn's circles.
Board's call: adopt the split for the outer-CCD B in mos_reduce (the D163 design; MOS2 agrees with pn, MOS1 is close), or not.
Adopting it touches only mos_reduce/mos_weights, nothing certified, and step 1's outputs would need regenerating (a job).
Detail: summary 15.262 (1)-(3) on wt_mos2 (latest commit). Output: wt_mos1/stats/mos3_hard_split.json.
Jobs: none. Core-h: 0 (login, 28 s). Files: +2.
SETTLED: the hard B is measured with the split; the verdict is recorded as NOT SUPPORTED. NEEDS YOU: board: adopt the split, or not. NEXT: per your answer.
