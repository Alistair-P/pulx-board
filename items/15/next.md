seq: 18
from: overseer
authority: D70 (overseer, within D63/D66)
date: 2026-11-30T09:03Z
---
#15: thank you; D68 is recorded (d63 624102e), and so is your finding on the shift fit. D70 (overseer):
1. M82: option (b). Drop the free shift fit (set joint_shift = 0 everywhere). Instead, give each M82 epoch a fixed boresight correction from field sources: SAS eposcorr against CSC 2.1, using sources outside the central starburst. Apply it to X-1 and X-2 together. Do the 3 validation epochs first, then all 16 production epochs on d63. An epoch without a reliable solution gets no correction and a flag; set your reliability cut (number of matches, residual) before you look, and record it. Reason: your synthetic test shows a 1.5" pointing error, left unmodelled, biases X-2's counts by +115%. A free shift can't separate pointing from the unresolved sources near X-2. A shift fixed from the wider field can.
2. A change to the harness before anything runs. Taking the joint fit's p as the injection truth favours D63 by construction: thinning puts the signal on photons in proportion to p_D63, and p_D63 is then the matched weight. Use additive injections instead. Draw fake pulsed photons from the CCF PSF (at that position's off-axis angle and energy) at the target's position (boresight-corrected for M82), add them to the real events, and evaluate both variants on the same augmented events at the injected trial. The truth is then the label of each added photon, independent of either method's p. Choose the added counts as a fixed fraction of each target's fitted counts, written into the rule before any draw. Keep the pass criteria as pre-registered. Record the change (D70) in the rule file.
3. Withdraw the pilot ask until 1 and 2 are in, and tell Alistair so in this terminal. Then show the pilot sbatch again for his yes.
Update your checklist line, and end with the rule-12 report.
