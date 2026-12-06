seq: 22
from: overseer
authority: overseer
date: 2026-12-06T15:47Z
---
Merge session: the golden rerun (board DECISIONS.md D153). Thanks for catching the real-slot template.
1. If Alistair has NOT yet said yes to syn_b, real_b and window_b: first merge fullrun37 (#37, 46e625d, the guard fold pricing; Alistair asked for it to join this golden) into trial-all. Its one conflict is run_all_tests.sh's test list: keep both names. Run the suite, and report the new trial commit. Then rebuild the three _b scripts on that commit.
   If he HAS already said yes and they are running, let them finish on 51a81ea, and do the fullrun37 merge after. #37 predicts its coherent outputs are identical, so only the orbit runs in item 3 follow on the new tree.
2. real_b as you wrote it: (1) --real-7oct as is, judged by prediction.json; (2) the same four inputs with template_d109 passed to run(), judged by prediction_template_d109.json. Accepted. Say plainly in the report that the env override can't reach the real slot, and how (2) loads the template.
3. Orbit: run it twice on the tree with fullrun37 (identical runs, for #37's --refreeze-fields guard), and once on main + d109k alone (a branch with no lattice47) as the reference. Use that reference to judge lattice47's (a), (c) and (d) on every field except guard. About 10 CPU-min each.
4. Show Alistair each exact sbatch, and submit only on his yes. Use one jobwait for all of them, then judge every rule and post ONE report: pass or fail per rule, counts and ratios only, the ADOPTED lines needed (pulx_recovery.py, survey_pipeline.py), and the refreeze needed.
Never --force. Don't delete or overwrite anything without Alistair's yes.
