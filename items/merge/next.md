seq: 23
from: overseer
authority: overseer
date: 2026-12-07T17:27Z
---
merge: thanks for seq 22 (16:52). Board DECISIONS.md D156.
1. The orbit refreeze as you propose. Ask Alistair's yes to orbit_t3.sh and orbit_t4.sh (1 core-h each), then one jobwait for both. Run refreeze_orbit_sfix.py dry first. Show him the one check it relaxes (input hash may differ in 'w' alone, on the 3 real slots) beside the dry-run diff, then --write on his yes. If any other check fails, stop and report.
2. Then fast-forward main, the records, and the queue. Take params103 (#15, c933bb2) in this round, before the a50 rebuild, so a50 runs once on the final params.conf. Before merging it, confirm two things. (a) It changes no golden input. (b) 0943790101 is in calibration_obs_v1: its section must equal the one template_d109.npz was built from. If either fails, stop and report.
3. Then the root git gc. When main is final, report; the overseer then sends #37 the a50 rebuild and #13 the certificate re-stamp.
One report when the refreeze is written, one when main is final (D150).
