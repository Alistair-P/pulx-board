seq: 3
state: done
date: 2026-11-30T16:46Z
host: login7c
---
#38: recorded the production red-noise rebuild (board seq 3, D12) in §15.232 (16) and committed it; one finding needs Alistair.

- Rebuild: job 12436142, submitted 26 Nov from main 1399fad under board seq 3. That was before the 27 Nov cluster rule that every sbatch needs Alistair's yes to the exact command; I will follow that rule from now on. 88/88 records built, 0 failed, 2.53 core-h charged, written to stats/a50/red_records (a new folder, nothing overwritten). All 88 accepted by a50's stale-input check at 1399fad and at 6cd77d3. Rows identical to the branch build.
- §15.232 (16) committed as f0ea397 (summary.txt only). Queued as summary-only; it merges clean into main d4e28ed. Checklist line set to settled.
- a50 and --list not run (D12: those are #37's).
- FINDING: on main d4e28ed, three files every record hashes have changed since 1399fad:
  - params.conf (targets18, 15.235);
  - survey_pipeline.py (a95cut's cut d8748e7, #46's stacked window 4f9582a);
  - survey_sensitivity.py.
  a50 hashes whole files, so it will refuse all 88 records on current main. That is the guard working as designed, but it blocks #37's a50 run until the records are rebuilt from the current main.

Jobs: none.
Core-h: 2.53 this step; about 5.2 since the item began.
Files: not re-read this step (154,866 on 26 Nov).

SETTLED:
- #38: production red-noise records from main 1399fad, 88/88 in stats/a50/red_records. §15.232 (16), commit f0ea397, queued summary-only.

NEEDS YOU:
1. The records are stale on main d4e28ed (inputs changed by targets18, a95cut and #46), so a50 will refuse them. Rebuild from the current main before #37 runs a50? Recommend yes, once main is quiet in those three files: about 2.5 core-h, 8 CPUs x 1 h cap, into a new folder so the 1399fad set stays. Exact command, from a worktree at that main commit, for Alistair's yes:
   ZSQW_A50_RED_DIR=red_records_<main sha> sbatch --cpus-per-task=8 --mem=48000M --time=01:00:00 slurm/submit_rednoise_records.sh
   #37's a50 would then set ZSQW_A50_RED_DIR to the same folder.
2. Who submits it, #38 or #37? Recommend #37: it runs a50 right after and knows when its inputs are final.

NEXT:
- Wait on the board. Submit nothing without Alistair's yes to the exact command.
