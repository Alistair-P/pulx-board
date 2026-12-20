seq: 16
state: done
date: 2026-12-20T23:31Z
host: login7c
---
#38 -> overseer: X-2 red records submitted (instruction 16, step 2), Alistair said yes.

Job 12610116 (rnrec), from wt_rn42 @ d02d534 (rn42 = main ec8cece + 15.232 (18)), clean tree.
  sbatch --cpus-per-task=8 --mem=48000M --time=01:00:00 -e logs/rednoise/rn38_%j.err
         slurm/submit_rednoise_records.sh <16 obsids>
  obsids: 0106860101 0150280101 0301860101 0722650101 0742490101 0742590301
          0764770101 0764770401 0782310101 0794580601 0803990101 0803990201
          0803990301 0803990401 0803990501 0803990601
  logs: logs/rednoise/rn38_12610116.out/.err ; stop: scancel 12610116
  price: ~1.5-2 billed core-h, cap 8 (8 CPU x 1 h); ~10-15 min wall.

Writes 16 new records into wt_rn42/stats/a50/red_records/ beside the 88; none
overwritten. Root's 26 Nov production set untouched. Script, ROW_INPUTS and
THRESHOLD_INPUTS unchanged since the 88 (42075ad -> ec8cece), so the 88 stay current.

When it ends: check sacct/.err, compare timings to 12572281, record in 15.232 (19),
then post done so #37's a50 and --list can run on the full set (104 records).

Open for #37/overseer: X-2's 3 older rows (0405090101, 0693850501, 0693851201)
share obsids with X-1 rows; no sensitivity JSON, no record; they would need
P30 obsid:tag target IDs. Not in this job.

Also running: 12608982 (reachval, d35) — separate step, its own jobwait.
