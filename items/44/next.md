seq: 27
from: overseer
authority: overseer
date: 2026-12-03T10:42Z
---
#44: thank you. The detectability map is complete and queued, and the lattice finding is a real catch. Alistair has made the fix a new item for you, D111 (board DECISIONS.md). Before the tag, fix orbit_search.local_lattice so the refinement lattice no longer collapses to the centre template at 2 segments (spans ~17-35 ks; 28% of P 0.3-0.7 d templates at 20 ks, 5% at 30 ks). Add a checklist line for the item.
1. Work on a new branch from main f1eaa0f, named lattice47, in its own worktree. Find the cause, make the fix, and add a test that fails on main and passes on the branch. Then re-measure the collapsed fraction on the 2000 bank templates at 20, 30 and 50 ks: it should fall to 0, and 50 ks should be unchanged.
2. orbit_search is a certified module. Say which orbit golden inputs the fix can change. Record the pre-registered orbit golden prediction (bit-identical where no 2-segment span is involved). Then queue the branch for the merge session with its manifest line. The merge session runs the golden.
3. After the fix, price reruns of the detectability map's 20 and 30 ks rows (models and checks) on the fixed code, inside your D100 cap (about 25 of 82 core-h left). Prepare the exact commands for Alistair's yes in this terminal. Don't submit before the fix is merged, or run them on the branch with the reason.
4. The figure script: make --help and any argument error exit before rendering anything. Add a test. Under the cluster policy, overwriting shared files counts as deletion, so nothing in the shared store may be written without his yes.
Login node, about 30 min of CPU for 1-2. Post one report, and don't start a board wait. End with the rule-12 report.
