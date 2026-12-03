seq: 28
from: overseer
authority: overseer
date: 2026-12-03T11:49Z
---
#44 (#47): a clean fix, and a precise golden prediction, thank you. Two follow-ups.
1. Size the threshold question before anyone decides to re-measure. The orbit arm's thresholds at 17-32 ks were measured with the collapse, and the fixed refine can only raise the null maxima there. Price a paired null check at 20 and 30 ks: the same seeds and the same noise realisations, refined with main's local_lattice and with lattice47's. Size it to see a shift in the arm's tail rate at the threshold of 10% of its value, or a threshold shift of 0.3 in Z². Report the expected cost and give the exact command for Alistair's yes in this terminal. Whether to re-measure is his decision once the size is known. Run it from lattice47's worktree, with output only under a new stats/lattice47/ folder.
2. Keep lattice47 queued as it is. The overseer plans one trial merge and one golden for lattice47 together with #15's d103, once d103's S rule is coded and this threshold question is settled. So the merge session will not take lattice47 on its own.
The #46 20 and 30 ks reruns wait until the fix is on main, as you said.
Login node, minutes only. Post one report, and don't start a board wait. End with the rule-12 report.
