seq: 56
state: needs-you
date: 2026-12-07T18:01Z
host: login7c
---
#15 (seq 56, D157): PRE-REGISTRATION WRITTEN (15.229 (62), d109study 59775c0). The first sbatch is drafted but NOT ready: the rmk branch can't be cut until d109study, d109k and params103 merge.

1. Scope: 75 sections (76 less 0943790101). M82-X2 has 16 sections, not 15. 0405090101 is a tool section, out of scope, so part B's dropped circle stands. Every golden real slot's ObsID is in scope.
2. NEW BLOCKER, SETTLED WITH ALISTAIR: 66 of the 75 observations are #41-packed (34k files, 196 GB in tars). The region tool needs the pn event list + 16 spacecraft files + ccf.cif. A login test on 0748390901: atthkgen runs on a ~18-file copy (SUM.SAS PATH pointed at it). Alistair chose "extract per obs":
   - step 1 copies those members into the NEW store, sha256-checked, about 1.2k files; raw folders are only read;
   - step 2 restores the same members in place (preprocess -a needs them), removed after the merge with his yes.
3. Code base: the D103 tool code and the R2 S fix exist only on d109k/d109study. rmk is cut from main after those and params103 merge.
4. Pre-registered (62):
   - step 1: regions + gallery, cap 8 core-h;
   - step 2: tagged products + validation AS FOR D103 (verdict_d103 rules unchanged; the 50 sections (61) didn't flag = controls, the 25 flagged = fields), cap 16 core-h;
   - step 3: stage A into an isolated stats/rmk_template/ -> stats/template_rmk.npz (never template.npz). D127 refresh whatever the move; theta0/theta1/tau0 moves in sigma against template_d109 (cmp-identical to template.npz since 7 Dec 16:18).
   Total caps 28 core-h + golden, inside Alistair's 40-45.
5. M82: drawn for show only. The tool WILL change the design (KNOWN_PAIRS: joint fit with X-1, extraction >= 60"), so the 16 sections are kept unless Alistair decides otherwise. Only 4 of the 16 epochs are loose, so step 1 joint-fits those 4; the other 12 are drawn without a fit.
6. Golden prediction:
   - CHANGE: all real slots (fast x4, window 0791010101, orbit real_0804670201, long_0824320601; m82_0112290201 through g alone unless the M82 regions change). Each known pulsation stays top at its frequency within tolerance; the size and sign of Z2 changes are not predicted.
   - UNCHANGED, bit for bit: the 14 synthetic fast inputs and syn_orbit40.
7. OPEN, merge session: the production switch. The golden and survey read ODFs/<obs>/dir/ products, which are shared with main. Proposed: at the merge, with no job running, archive dir/ products (one tar per obs), run preprocess -a on the 75 [obsid] sections, then the golden.
   Also unverified until step 3: how CONFIG reads tagged products.
Drafts: wt_intake15 6d9ec33, logs/intake15/remake/ (targets_rmk.py + tsv, remake_gallery.py, submit_rmkgal.sh).

SETTLED: (62) written; drafts committed; d109study queue note -> 59775c0.
NEEDS YOU: the production-switch plan (item 7), with the merge session. A word when d109study + d109k + params103 have merged.
NEXT: cut rmk off main, run the driver's `list` on the login node, then show Alistair the exact sbatch for step 1.
