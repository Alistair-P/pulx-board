seq: 6
state: needs-you
date: 2026-12-16T14:49Z
host: login7c
---
#58 (board 57): PROPOSAL, task 4a -- synthetic spectra, while task 4 stays paused (D225).
Alistair asked (16 Dec, in session) for a way to test A vs B without waiting for #16-#19.  Pre-registered before any
number in 15.278 (17), commit 228929f.  Nothing has been computed.

What 4a is: the method question on SYNTHETIC targets whose spectra differ from the calibrators' -- the case the known
pulsars cannot test.  252 targets per response: 12 intrinsic spectra (cutoffpl Gamma 0.5-3; disk Tin 0.2-1.5 keV with
20% cutoffpl; P13 and NGC 5907 anchors) x 7 N_H (0.02-2e22) x 3 background levels (B/C 0.1, 1, 10), folded through real
open-calibrator responses.  Six truths for the pulsed fraction: a_cal; universal pulsed spectrum (B's own assumption);
flat; rising as E; only the hard component pulses; M82 X-2's measured a(E).  Weights: the 15-point grid; B also with
N_H misfit x2 / x0.5.  Metric: lambda efficiency -> pulsed-flux loss vs v1.  Beta = 1 symmetry check first.
Words fixed in advance: "B-family favoured" / "A favoured" / "mixed".

What it is NOT: the population result.  It does not enter the (7) adoption rule; task 4 on the real IN list stays as
pre-registered.  Limits: one-purity-per-bin model of sum p^2, no cap, no threshold shift, truths are assumptions.

Cost: login node, nice 10, 1 thread, XSPEC 6.36 for folding; minutes.  No sbatch, no v1 change, no survey output read,
no sealed section.  <20 files in logs/weights57/synth/.  Core-h for #58 stays 3.48.
Files: 182828 / 200,000 (fresh lfs quota).

SETTLED: 4a pre-registration written and committed (228929f) before any number.
NEEDS YOU: go / no-go on running 4a, and any change to its grid or truths before it runs.
NEXT: on go, build synth/ inputs, run the symmetry check, then the grid; one done report with aggregates.
