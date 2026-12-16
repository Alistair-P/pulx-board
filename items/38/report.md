seq: 14
state: needs-you
date: 2026-12-16T13:57Z
host: login7c
---
#38 seq 14 (D12 step): red-noise records rebuild from main 42075ad -- READY, needs Alistair's yes. Seq 12 resume also waits.

Set-up (no job run, nothing overwritten):
- Clean worktree /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_rn42 (branch rn42) at main 42075ad.
- Production stats inputs are symlinked as in the other worktrees: template.npz 422ac772 (= template_rmk_d),
  survey_pipeline 426518c8 (ADOPTED), validated.json 8c1505e1.
- stats/a50 is a REAL folder in rn42, so the new records go to wt_rn42/stats/a50/red_records. The 26 Nov
  production set in the root tree (stats/a50/red_records, 88) is left untouched for the comparison and for the overseer to switch.
- Nothing is committed in rn42 before the job, so every record will carry git 42075ad.
- Pre-check against today's files: of the 88 old records, 58 have changed events (the re-made sections) and 30 do not.
  The row and threshold inputs of all 88 are stale (code, template and params changed since 1399fad), so all 88 are rebuilt.

Job (needs Alistair's yes; same script as 26 Nov, with only a separate .err added on the command line):
  cd /cosma5/data/durham/dc-paga3/ODFs/z_sq_weighting_wt_rn42
  sbatch --cpus-per-task=8 --mem=48000M --time=01:00:00 -e logs/rednoise/rn38_%j.err slurm/submit_rednoise_records.sh
  26 Nov: 19 min on 8 CPUs, 2.5 core-h. Expected ~3 billed core-h, cap 8. 89 files.
After the job: report the records' commit, counts, and level shifts (red, rows) against the old set, split
re-made (58) vs unchanged (30) sections. Its outputs are separate from 12570212's.

Still waiting: Alistair's yes to resume the seq 12 nulls (wt_d35: sbatch slurm/submit_reach_nulls.sh, ~160 core-h).
