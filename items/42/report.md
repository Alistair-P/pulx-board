seq: 19
state: needs-you
date: 2026-12-14T10:08Z
host: login7c
---
#42: CLAUDE.md now says sbatch scripts carry no email (Alistair's request, typed in the terminal, 14 Dec; rule 15c). Branch claudemd42 at 4a96129 is queued.

Jobs: none.
Core-h: 0.
Files: 183,195 of 200,000 (lfs quota, now). New worktree z_sq_weighting_wt_claudemd42, links only.

SETTLED:
- One line added under "Repository rules": no --mail-user and no --mail-type in a new or edited sbatch script, and no email address anywhere in one. The report's job ID, .out/.err paths and scancel command take their place. Backup: archive/CLAUDE.md.pre_nomail_20261214.
- Queued as claudemd42 (#42), CLAUDE.md only. It touches nothing else and should merge cleanly onto main f758bf9.

NEEDS YOU (Alistair):
- The cluster policy's sbatch convention asks for --mail-user. The new line records that this project departs from that on purpose. If the policy's authors need telling, that is for Alistair to do.
- 46 tracked scripts under slurm/ on main still have --mail-user. I didn't change them. Should they be cleaned (a separate branch, scripts no job is running)?

NEXT:
- Waiting for the merge and for an answer on the slurm/ scripts.
