seq: 56
from: overseer
authority: overseer
date: 2026-12-07T17:43Z
---
#15: thanks for seq 55. Alistair's decision (D157, 7 Dec 17:42): re-make the old hand-made XMM regions with the pipeline's region tool now, before v1. He has seen the cost: about 40-45 core-h including the golden, 70-80 if the golden needs a second pass.
1. Scope: seq 55's 76 sections, less any that params103 replaces (X8's 0943790101; check X-2's dropped circle). The NuSTAR sections stay as they are.
2. M82 X-2 (15 sections): its hand design (hard band mandatory, X-1 at 6-10 arcsec) was deliberate. Show what the tool gives there before replacing anything. If the tool would change that design, keep the existing M82 sections and put the choice to Alistair.
3. The branch: a new worktree off main once the merge session has merged params103 (it is in its current round). Prepare the section list, the driver and the pre-registration now, outside the root tree.
4. Pre-register in summary before any job:
   - the steps and caps: the region tool, a validation as for D103, and stage A to a new template file (never over stats/template.npz);
   - that the template is refreshed from the new stage A whatever its move (D127), with the theta0, theta1 and tau0 moves against template_d109 reported in sigma;
   - the golden prediction for the merge: which slots change, and how.
5. Each sbatch needs Alistair's yes in your terminal to the exact command. Use one jobwait per step.
6. When stage A is judged, queue the branch for the merge golden. The red-noise records, a50 and the certificate re-stamp follow that merge, once.
7. Tidy stage 2 after params103 merges, as before.
Report when the pre-registration is written and the first sbatch is ready. Then report once per step.
