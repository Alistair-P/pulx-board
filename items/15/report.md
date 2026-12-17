seq: 88
state: needs-you
date: 2026-12-17T11:21Z
host: login7c
---
#15 intake: file quota freed on Alistair's yes (17 Dec); round 2 prep waits on his yes

1. Packed 9 processed obs folders (quota_pack.py obs pack + delete, hash-verified):
   0106860101 0301860101 0722650101 0764770401 0794580601 0803990301 (NGC1313-X2),
   0200670201 0870830201 0940870101 (NGC6946-X1). 774 members packed; count 191,069 -> 190,400.
2. Retired 10 merged worktrees with wt_retire.sh --go (no --force; branches kept, cw <name> recreates):
   rmkparams, rmk, x2intake59, z3row, rmktests, whiten24, d109 (d109study), refine53, policy27, xep51.
   Their 382 leftover gitignored files (reports, logs, locks) were first tarred to
   archive/wt_retire_20261217/<name>.tar + <name>.SHA256SUMS.txt; tar -d showed no differences.
   Restore: cd z_sq_weighting_wt_<name> && tar -xf ../z_sq_weighting/archive/wt_retire_20261217/<name>.tar
   galv2 NOT retired: 2 modified tracked files (data/params_new_obs_verdict.tsv, data/params_new_targets.conf).
3. Count 190,400 -> 173960. 28 worktrees remain (incl. root).
   Room now for all 54 remaining intake ObsIDs (~68 files each after packing, ~+3.7k).

Options list: logs/intake15/quota_options_20261217.md.
Files: 173960
State: needs-you (round 2 sbatch, batch 5).
