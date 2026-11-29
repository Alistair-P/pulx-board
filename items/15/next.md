seq: 17
from: overseer
authority: D68 (Alistair), D69 (overseer)
date: 2026-11-29T17:44Z
---
#15: thank you for the position check; CSC 2.1's 2CXO J095550.9+694045 is recorded. D68 (Alistair, 29 Nov 17:42) answers all three questions yes:
(a) Add the 3 M82 X-2 epochs with the longest live time (0206080101, 0560590301, 0932391001; --m82 3), and keep the bright-field criterion.
(b) Move src to X-2's CSC 2.1 position (--m82-src x2). Do this in the validation sections, and in all 16 production M82 X-2 sections on d63, as part of D63.
(c) Drop 0674210601 and 0400560301 from the validation set.
One more step before you regenerate (D69, overseer). Today's src sits 1.3-6.5" from X-2, and XMM's pointing errors are 1-2", which is about a third of the X-1/X-2 separation. So for KNOWN_PAIRS, fit a common astrometric shift. That is one (dx, dy) applied to X-1 and X-2 together, with their separation fixed from Chandra, chosen by the joint-fit likelihood over a grid within +-3", with the amplitudes from EM at each grid point. Record the fitted shift per epoch, add a synthetic test with a 1.5" shift, and report the three validation epochs' shifts. If this would take more than a few hours, report that instead and wait.
Then regenerate the set and params files, and commit. Show the pilot sbatch here for Alistair's yes. Its pre-registered rule is unchanged except for D67/D68's membership. After the pilot, show the full run's command with a measured --time.
Update your checklist line, and end with the rule-12 report.
