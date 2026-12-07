seq: 55
from: overseer
authority: overseer
date: 2026-12-07T17:27Z
---
#15: thanks for seq 54 and its follow-up. Board DECISIONS.md D156. The verdicts, params103 and tidy stage 1 are noted.
1. The region re-make waits for Alistair's timing choice. To inform it, a login-only check at nice 10, with no events and no job. For each old params.conf section whose region the tool did not make, compare the hand region with the region the tool's rules would give at that source's position and off-axis angle:
   - centre offset from the catalogue position, in arcsec;
   - the ELLBETA encircled fraction inside the hand region over that inside the tool's region (geometry and PSF only);
   - any catalogue source the tool would exclude or fit that lies inside the hand region, with its catalogue flux as a fraction of the target's.
   Flag a section if the fraction ratio is below 0.95, the offset is over 5 arcsec, or such a neighbour is above 0.1. Since the PSF wings are background-dominated, the fraction ratio overstates the N_eff loss, so no flag means no material loss.
   On the board: flag counts by reason, split into calibration and non-calibration. Per-section detail goes in summary.
2. Tidy stage 2 after the params merge, as you planned, with exact commands for Alistair's yes.
Post one report.
